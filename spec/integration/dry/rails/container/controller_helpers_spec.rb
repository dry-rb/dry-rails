# frozen_string_literal: true

RSpec.describe Dry::Rails::Features::ControllerHelpers do
  describe "#resolve" do
    context "with ApplicationController" do
      subject(:controller) do
        ApplicationController.new
      end

      it "resolves container component" do
        expect(controller.resolve(:mailer)).to be_instance_of(Mailer)
      end
    end

    context "with ActionController::API" do
      subject(:controller) do
        ActionController::API.new
      end

      it "resolves container component" do
        expect(controller.resolve(:mailer)).to be_instance_of(Mailer)
      end
    end
  end

  describe "auto injection" do
    context "with ApplicationController subclass" do
      subject(:controller) do
        Class.new(ApplicationController) do
          include Dummy::Deps["mailer"]
        end.new
      end

      it "injects dependencies" do
        expect(controller.mailer).to be_instance_of(Mailer)
      end
    end

    context "with ActionController::API subclass" do
      subject(:controller) do
        Class.new(ActionController::API) do
          include Dummy::Deps["mailer"]
        end.new
      end

      it "injects dependencies" do
        expect(controller.mailer).to be_instance_of(Mailer)
      end
    end
  end
end
