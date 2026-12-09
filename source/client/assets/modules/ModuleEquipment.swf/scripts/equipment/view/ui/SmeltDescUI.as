package equipment.view.ui
{
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import mmo.Config;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class SmeltDescUI extends UISprite
   {
      
      private var _mainTitle:UISkin;
      
      private var _descBg:UISkin;
      
      private var _descTextBg1:UISkin;
      
      private var _descTextBg2:UISkin;
      
      private var _descTitle:Label;
      
      private var _desc1:Label;
      
      private var _desc2:Label;
      
      private var _desc3:Label;
      
      private var _desc4:Label;
      
      private var _desc5:Label;
      
      private var _desc6:Label;
      
      private var _desc7:Label;
      
      private var _detail:Label;
      
      public function SmeltDescUI()
      {
         var topId:int = 0;
         var topXML:XML = null;
         var topXMLList:XMLList = null;
         var smeltTimesMax:int = 0;
         super();
         this._mainTitle = UIManager.getUISkin("equipmentTitle");
         this._mainTitle.width = 133;
         this._mainTitle.height = 42;
         this._mainTitle.y = 4;
         this.addChild(this._mainTitle);
         this._descBg = UIManager.getUISkin("descBorder");
         this._descBg.y = 47;
         this._descBg.width = 289;
         this._descBg.height = 344;
         this.addChild(this._descBg);
         this._descTextBg1 = UIManager.getUISkin("areaBack");
         this._descTextBg1.y = 73;
         this._descTextBg1.width = 290;
         this._descTextBg1.height = 46;
         this.addChild(this._descTextBg1);
         this._descTextBg2 = UIManager.getUISkin("areaBack");
         this._descTextBg2.y = 123;
         this._descTextBg2.width = 290;
         this._descTextBg2.height = 212;
         this.addChild(this._descTextBg2);
         this._descTitle = new Label(Globalization.zhuangbeishuoming1,TextFormatLib.format_0xFFB932_12px,null,true,false);
         this._descTitle.x = 2;
         this._descTitle.y = 50;
         this._descTitle.autoSize = "center";
         this._descTitle.width = 286;
         this.addChild(this._descTitle);
         this._desc1 = new Label(Globalization.zhuangbeishuoming2,TextFormatLib.format_0xFFB932_12px,null,true,false);
         this._desc1.x = 2;
         this._desc1.y = 76;
         this._desc1.autoSize = "center";
         this._desc1.width = 286;
         this.addChild(this._desc1);
         this._desc2 = new Label(Globalization.zhuangbeishuoming3,TextFormatLib.format_0xFFB932_12px,null,true,false);
         this._desc2.x = 2;
         this._desc2.y = 96;
         this._desc2.autoSize = "center";
         this._desc2.width = 286;
         this.addChild(this._desc2);
         this._desc3 = new Label(Globalization.zhuangbeishuoming4,TextFormatLib.whiteLeading_12px_6);
         this._desc3.x = 16;
         this._desc3.y = 128;
         this._desc3.width = 263;
         this._desc3.wordWrap = true;
         this.addChild(this._desc3);
         this._desc4 = new Label(Globalization.zhuangbeishuoming5,TextFormatLib.whiteLeading_12px_6);
         this._desc4.x = 16;
         this._desc4.y = 178;
         this._desc4.width = 263;
         this._desc4.wordWrap = true;
         this.addChild(this._desc4);
         this._desc5 = new Label(Globalization.zhuangbeishuoming6,TextFormatLib.whiteLeading_12px_6);
         this._desc5.x = 16;
         this._desc5.y = 228;
         this._desc5.width = 263;
         this._desc5.wordWrap = true;
         this.addChild(this._desc5);
         topId = int(Config.TOPLIMIT_SMELT);
         topXML = XmlManager.getXml("top_limit");
         topXMLList = topXML.children().(@id == topId);
         smeltTimesMax = int(topXMLList.@topLimit);
         this._desc7 = new Label(StringUtil.substitute(Globalization.getString("equipment.67"),smeltTimesMax),TextFormatLib.whiteLeading_12px_6);
         this._desc7.x = 16;
         this._desc7.y = 278;
         this._desc7.width = 263;
         this._desc7.wordWrap = true;
         this.addChild(this._desc7);
      }
   }
}

