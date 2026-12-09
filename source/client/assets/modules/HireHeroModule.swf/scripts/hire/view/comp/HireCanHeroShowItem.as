package hire.view.comp
{
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import game.manager.XmlManager;
   import game.modules.chat.msgInfo.MessageReceive;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.Icon;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class HireCanHeroShowItem extends UISprite
   {
      
      private var bg:UISkin;
      
      private var lineSkin:UISkin;
      
      private var itemNameLb:Label;
      
      public var openLb:Label;
      
      private var itemSolt:Icon;
      
      public var overBg:UISkin;
      
      public var selectBg:UISkin;
      
      public var hid:int;
      
      public function HireCanHeroShowItem()
      {
         super();
         this.initComp();
      }
      
      private function initComp() : void
      {
         this.overBg = UIManager.getUISkin("selected_general");
         this.overBg.width = 95;
         this.overBg.height = 110;
         this.overBg.visible = false;
         this.bg = UIManager.getUISkin("group_bg");
         this.bg.width = 95;
         this.bg.height = 110;
         addChild(this.bg);
         var _loc1_:UISkin = UIManager.getUISkin("group_bg");
         _loc1_.x = 20;
         _loc1_.y = 8;
         _loc1_.width = 50;
         _loc1_.height = 50;
         addChild(_loc1_);
         this.itemSolt = new Icon();
         this.itemSolt.setMask(50,50);
         this.itemSolt.x = 20;
         this.itemSolt.y = 8;
         addChild(this.itemSolt);
         this.itemNameLb = new Label("",TextFormatLib.format_0xffed89_12px,null,false);
         this.itemNameLb.autoSize = "center";
         this.itemNameLb.x = 5;
         this.itemNameLb.y = 60;
         this.itemNameLb.width = 90;
         this.itemNameLb.height = 25;
         addChild(this.itemNameLb);
         this.lineSkin = UIManager.getUISkin("line2");
         this.lineSkin.width = 90;
         this.lineSkin.x = 1;
         this.lineSkin.y = 80;
         addChild(this.lineSkin);
         this.openLb = new Label("",TextFormatLib.format_0xffb932_12px);
         this.openLb.x = 34;
         this.openLb.y = 82;
         addChild(this.openLb);
         addChild(this.overBg);
         this.selectBg = UIManager.getUISkin("selected_general");
         this.selectBg.width = 95;
         this.selectBg.height = 110;
         this.selectBg.visible = false;
         addChild(this.selectBg);
      }
      
      public function setInfo(param1:Object) : void
      {
         var curHtid:int = 0;
         var heroHeadStr:String = null;
         var cl:String = null;
         var curObj:Object = param1;
         this.hid = curObj.hid;
         curHtid = int(curObj.htid);
         heroHeadStr = XmlManager.heroTemplete.children().(@htid == curHtid).attribute("headId");
         this.itemSolt.setData(UrlManager.getHeroUrl(heroHeadStr));
         cl = MessageReceive.parseColor(curObj.nameColor);
         this.itemNameLb.htmlText = StringUtil.substitute(Globalization.getString("hireHero.2"),cl,curObj.name);
         this.itemSolt.setToolTip("<font color=\'" + cl + "\'>Lv." + curObj.lv + curObj.name + "</font>",UISprite.RIGHT_MIDDLE);
      }
   }
}

