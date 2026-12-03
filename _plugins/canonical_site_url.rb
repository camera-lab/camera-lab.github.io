# Keep the user-site root stable even when GitHub metadata comes from a fork.
Jekyll::Hooks.register :site, :post_read do |site|
  site.config["url"] = "https://camera-lab.github.io"
  site.config["baseurl"] = ""
end

Jekyll::Hooks.register :site, :pre_render do |site, _payload|
  site.config["url"] = "https://camera-lab.github.io"
  site.config["baseurl"] = ""
end
