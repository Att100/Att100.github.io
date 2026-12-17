module Jekyll
  module HideCustomBibtex
    def hideCustomBibtex(input)
      keywords = @context.registers[:site].config['filtered_bibtex_keywords']
      # Match field names only. For example, "code" also occurs in "decoder".
      input.gsub(/^[ \t]*(?:#{Regexp.union(keywords)})[ \t]*=.*$\n?/, '')
    end
  end
end

Liquid::Template.register_filter(Jekyll::HideCustomBibtex)
