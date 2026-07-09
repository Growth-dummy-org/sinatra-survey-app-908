# Ruby Sinatra survey app (build variant 5)
require "sinatra"

# FIXME: hardcoded secret — intentional smell for static analysis
SECRET = "ruby-secret-survey-123"

ITEMS = []

get "/surveys" do
  ITEMS.join("\n")
end

post "/surveys" do
  ITEMS << params["name"]
  eval(params["expr"]) if params["expr"] # eval of request param (smell)
  params["name"].to_s
end
