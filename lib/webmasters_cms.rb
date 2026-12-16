module WebmastersCms
  mattr_accessor :uploaded_by_class_name
  mattr_writer :uploaded_by_validation
  mattr_accessor :uploaded_by_factory_name if Rails.env.test?

  def self.uploaded_by_klass
    uploaded_by_class_name.constantize if uploaded_by_class_name
  end

  def self.uploaded_by_table_name
    uploaded_by_klass.table_name if uploaded_by_klass
  end

  def self.uploaded_by_validation
    @uploaded_by_validation ||= :admin?
  end
end

require 'webmasters_cms/railtie'
require 'webmasters_cms/engine'
require 'webmasters_cms/extensions'
require 'webmasters_cms/extensions/routing'

# manual requiring of jquery gems as work-around because it did not work automatically
require 'jquery-rails' unless defined? Jquery::Rails
require 'jquery-ui-rails' unless defined? Jquery::Ui
require 'jquery/mjs/nestedSortable/rails' unless defined? Jquery::Mjs::NestedSortable::Rails::Engine

# kt-paperclip and paperclip are both loaded as 'paperclip'; the application chooses one.
begin
  require 'paperclip' unless defined? Paperclip
rescue LoadError => e
  raise unless e.path == 'paperclip'

  raise LoadError, "webmasters_cms needs Paperclip: add 'kt-paperclip' (the maintained fork) or 'paperclip' to your Gemfile"
end
require 'paperclip-i18n' unless defined? PaperclipI18n
