class WebmastersCms::ActiveLanguage < WebmastersCms::ApplicationRecord
  validates :code, uniqueness: {case_sensitive: true}, presence: true

  # config/languages.json: by Phil Teare, using Wikipedia data. Plain JSON without comments: json
  # 2.21 warns about comments, json 3.0 refuses them.
  AVAILABLE_LANGUAGES = ActiveSupport::JSON.decode(File.read(
    ::WebmastersCms::Engine.root.join("config", "languages.json")))

  AVAILABLE_LANGUAGE_SELECT_OPTIONS = AVAILABLE_LANGUAGES.inject({}) do |sum, code_names|
    code, names = code_names
    nativename = names['nativeName']
    name = names['name']
    sum["#{nativename} (#{name})"] = code
    sum
  end

  after_create :create_index_page_if_first_page

  def create_index_page_if_first_page
    WebmastersCms::Page.create_dummy_page_for_language(code)
    true
  end

  def self.active?(code)
    where(code: code).exists?
  end

  def name
    AVAILABLE_LANGUAGES[code]['nativeName']
  end

  def english_name
    AVAILABLE_LANGUAGES[code]['name']
  end
end
