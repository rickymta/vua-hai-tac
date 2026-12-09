package gemSignature.view.component
{
   import flash.display.Sprite;
   import game.items.framework.items.Gem;
   import game.items.framework.templates.Template_Gem;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.xmlParsers.affix.AffixManager;
   import gemSignature.manager.GemPrintManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.label.Label;
   
   public class PrintPropertyItem extends Sprite
   {
      
      private var _printPropertyLabel:Label;
      
      public function PrintPropertyItem()
      {
         super();
         var _loc1_:UISkin = UIManager.getUISkin("descBorder");
         _loc1_.setSize(130,80);
         this.addChild(_loc1_);
         this._printPropertyLabel = new Label("",TextFormatLib.format_0xffb932_12px_verdana);
         this._printPropertyLabel.x = 8;
         this._printPropertyLabel.y = 21;
         this._printPropertyLabel.autoSize = "center";
         this._printPropertyLabel.width = 110;
         this.addChild(this._printPropertyLabel);
      }
      
      public function setPropertyValue(param1:Gem, param2:Boolean = false) : void
      {
         var printProperty:int = 0;
         var propertyXML:XML = null;
         var gem:Gem = param1;
         var isNext:Boolean = param2;
         var temp:Template_Gem = gem.template as Template_Gem;
         var gemMaxLv:int = GemPrintManager.getCurPrintMaxLv(temp);
         if(gem.printLv == gemMaxLv && isNext)
         {
            this._printPropertyLabel.htmlText = "";
            return;
         }
         if(gem.printLv == 0 && !isNext)
         {
            printProperty = int(temp.qualityId[0]);
            propertyXML = XmlManager.getXml("imprintQuality").children().(@id == printProperty)[0];
            this._printPropertyLabel.htmlText = AffixManager.creatAffix(int(propertyXML.@quality),0).print();
         }
         else
         {
            printProperty = isNext ? int(temp.qualityId[gem.printLv]) : int(temp.qualityId[gem.printLv - 1]);
            propertyXML = XmlManager.getXml("imprintQuality").children().(@id == printProperty)[0];
            this._printPropertyLabel.htmlText = AffixManager.creatAffix(int(propertyXML.@quality),int(propertyXML.@value)).print();
         }
      }
      
      public function clearProperty() : void
      {
         this._printPropertyLabel.text = "";
      }
   }
}

