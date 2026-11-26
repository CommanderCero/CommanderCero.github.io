# based on https://distresssignal.org/busting-css-cache-with-jekyll-md5-hash
# https://gist.github.com/BryanSchuetz/2ee8c115096d7dd98f294362f6a667db
module Jekyll
    module CacheBust
        class CacheDigester
            require 'digest/md5'
            require 'pathname'

            attr_accessor :file_name, :directory

            def initialize(file_name:, directory: nil)
                self.file_name = file_name
                self.directory = directory
            end

            # build_id is mixed in because PurgeCSS rewrites the CSS after the
            # build, so source contents alone do not reflect the deployed file.
            def digest!(build_id)
                [file_name, '?', Digest::MD5.hexdigest(file_contents + build_id)].join
            end

            private

            def directory_files_content
                target_path = File.join(directory, '**', '*')
                Dir[target_path].map{|f| File.read(f) unless File.directory?(f) }.join
            end

            def file_content
                local_file_name = file_name.slice((file_name.index('assets/')..-1))
                File.read(local_file_name)
            end

            def file_contents
                is_directory? ? file_content : directory_files_content
            end

            def is_directory?
                directory.nil?
            end
        end

        def bust_file_cache(file_name)
            CacheDigester.new(file_name: file_name, directory: nil).digest!(build_id)
        end

        def bust_css_cache(file_name)
            CacheDigester.new(file_name: file_name, directory: '_sass').digest!(build_id)
        end

        private

        def build_id
            @context.registers[:site].time.to_i.to_s
        end
    end
end

Liquid::Template.register_filter(Jekyll::CacheBust)