require "./spec_helper"

describe Ara3998 do
  it "calculates the deterministic demo" do
    r = Ara3998.demo
    r[0].should be_close(300.0, 0.01)
    r[1].should be_close(100.0, 0.01)
    r[2].should be_close(16.6667, 0.01)
    r[3].should be_close(16.0, 0.01)
  end

  it "matches a hand-checked financial case" do
    # net 9000-7500=1500; per month 1500/3=500; kept 1500/9000*100=16.67; entries 60/3=20
    r = Ara3998.calculate(60.0, 3.0, 9000.0, 7500.0, 1)
    r[0].should be_close(1500.0, 0.01)
    r[1].should be_close(500.0, 0.01)
    r[2].should be_close(16.6667, 0.01)
    r[3].should be_close(20.0, 0.01)
  end

  it "is educational: no advice, no bank connection, local export/import" do
    page = Ara3998::PAGE
    page.should contain("no personalized financial advice")
    page.should contain("sem recomendação financeira personalizada")
    page.should contain("sin recomendación financiera personalizada")
    page.should contain(%(id="expbtn"))
    page.should contain(%(id="impfile"))
    File.read("README.md").should contain("no personalized financial advice")
    File.read("README.pt-BR.md").should contain("sem recomendação financeira personalizada")
    File.read("README.es.md").should contain("sin recomendación financiera personalizada")
  end

  it "applies the variant factor" do
    Ara3998.calculate(48.0, 3.0, 1800.0, 1500.0, 3)[0].should be_close(300.0, 0.01)
  end

  it "rejects negative inputs and bad variants" do
    expect_raises(ArgumentError) { Ara3998.calculate(-1.0, 1.0, 1.0, 1.0) }
    expect_raises(ArgumentError) { Ara3998.calculate(1.0, 1.0, 1.0, 1.0, 9) }
  end

  it "serves a trilingual page (EN default, PT, ES) with a saved preference" do
    page = Ara3998::PAGE
    page.should contain(%("en"))
    page.should contain(%("pt"))
    page.should contain(%("es"))
    page.should contain("localStorage")
    page.should contain("data-lang=\"pt\"")
    page.should contain("data-lang=\"es\"")
    page.should contain(Ara3998::NAME_PT)
    page.should contain(Ara3998::NAME_ES)
  end

  it "ships three linked READMEs" do
    File.read("README.md").should contain("README.pt-BR.md")
    File.read("README.md").should contain("README.es.md")
    File.exists?("README.pt-BR.md").should be_true
    File.exists?("README.es.md").should be_true
  end

  it "is an accessibility example: skip link, visible focus, aria-live, reduced motion, alt text" do
    page = Ara3998::PAGE
    page.should contain(%(class="skip"))
    page.should contain(":focus-visible")
    page.should contain(%(aria-live="polite"))
    page.should contain("prefers-reduced-motion")
    page.should contain(%(role="img"))
    File.read("README.md").should contain("![demo](assets/demo.gif)")
    File.read("README.md").should contain(%(alt="))
  end

  it "renders a deterministic chart" do
    Ara3998.grafico_svg.should eq(Ara3998.grafico_svg)
    Ara3998.grafico_svg.should contain("<svg")
  end
end
