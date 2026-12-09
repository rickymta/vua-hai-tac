package preferenceshop.view
{
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import preferenceshop.utils.Texture;
   import util.Globalization;
   
   public class PreferenceDayComp extends UISprite
   {
      
      private var itemPre:SingleItem;
      
      private var dayBg:UISkin;
      
      private var dayTxt:UISkin;
      
      private var refreshLb:Label;
      
      private var refreshBg:UISkin;
      
      public function PreferenceDayComp()
      {
         super();
         this.initUI();
      }
      
      private function initUI() : void
      {
         this.dayBg = UIManager.getUISkin(Texture.DAYBG);
         addChild(this.dayBg);
         this.dayBg.x = 10;
         this.dayBg.y = 10;
         this.dayTxt = UIManager.getUISkin(Texture.DAYTXT);
         addChild(this.dayTxt);
         this.dayTxt.x = this.dayBg.x + 140;
         this.dayTxt.y = this.dayBg.y + 38;
         this.itemPre = new SingleItem();
         addChild(this.itemPre);
         this.itemPre.x = this.dayTxt.x + 80;
         this.itemPre.y = this.dayBg.y + 123;
         this.refreshBg = UIManager.getUISkin(Texture.TIMEBG);
         this.refreshBg.x = this.dayBg.x + 35;
         this.refreshBg.y = this.dayBg.y + 335;
         this.refreshBg.width = 400;
         this.refreshBg.height = 25;
         addChild(this.refreshBg);
         this.refreshLb = new Label("",TextFormatLib.format_0xfbedbc_12px);
         this.refreshLb.x = this.dayBg.x + 220;
         this.refreshLb.y = this.dayBg.y + 338;
         addChild(this.refreshLb);
         var _loc1_:int = int(XmlManager.preferenceShopXML.children().attribute("refreshtime"));
         this.refreshLb.htmlText = StringUtil.substitute(Globalization.getString("preferenceshop.5"),_loc1_);
      }
      
      public function setData(param1:int, param2:Array) : void
      {
         var awardStr:String = null;
         var awardArr:Array = null;
         var idIndex:int = param1;
         var idArr:Array = param2;
         awardStr = XmlManager.preferenceRewardXML.children().(@id == idIndex).attribute("directid");
         awardArr = awardStr.split("|");
         this.itemPre.updataItem(int(awardArr[0]),int(awardArr[1]));
         this.itemPre.awardId = int(idIndex);
         this.itemPre.awardItemIndex = int(awardArr[0]);
         if(idArr.indexOf(idIndex) != -1)
         {
            this.itemPre.buyBtn.text = Globalization.getString("guildChallenge.38");
            this.itemPre.buyBtn.enabled = false;
         }
         else
         {
            this.itemPre.buyBtn.text = Globalization.getString("union.45");
            this.itemPre.buyBtn.enabled = true;
         }
      }
   }
}

