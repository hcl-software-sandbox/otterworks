require 'rails_helper'
require 'open3'

RSpec.describe 'production environment' do
  it 'boots with a tagged logger' do
    env = { 'RAILS_ENV' => 'production', 'SECRET_KEY_BASE' => 'spec-secret-key-base' }
    script = 'print Rails.logger.respond_to?(:tagged)'
    output, status = Open3.capture2e(env, 'bin/rails', 'runner', script, chdir: Rails.root.to_s)

    expect(status).to be_success, output
    expect(output).to end_with('true')
  end
end
