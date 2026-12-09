package redpaper.uicomp
{
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import game.manager.XmlManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.Icon;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import util.Globalization;
   
   public class GrapWinItem extends UISprite
   {
      
      private var goldNum:Label;
      
      private var nameLb:Label;
      
      public var fuid:int;
      
      private var grapUserIcon:Icon;
      
      private var luckyIcon:UISkin;
      
      private var curBg:UISkin;
      
      public function GrapWinItem()
      {
         super();
         this.curBg = UIManager.getUISkin("text_bg_2");
         this.curBg.setSize(230,52);
         addChild(this.curBg);
         var _loc1_:UISkin = UIManager.getUISkin("black_bg3");
         _loc1_.setSize(50,50);
         addChild(_loc1_);
         _loc1_.x = 1;
         _loc1_.y = 1;
         this.luckyIcon = UIManager.getUISkin("RedLuckyIcon");
         this.luckyIcon.x = 23;
         this.luckyIcon.y = -5;
         this.luckyIcon.visible = false;
         this.grapUserIcon = new Icon();
         this.grapUserIcon.x = 1;
         this.grapUserIcon.x = 1;
         addChild(this.grapUserIcon);
         addChild(this.luckyIcon);
         this.nameLb = new Label("",TextFormatLib.format_0xffed89_12px);
         this.nameLb.x = 63;
         this.nameLb.y = 15;
         addChild(this.nameLb);
         this.goldNum = new Label("",TextFormatLib.format_0xffed89_12px);
         this.goldNum.x = this.nameLb.x + 105;
         this.goldNum.y = this.nameLb.y;
         addChild(this.goldNum);
      }
      
      public function updataGrapWinLb(param1:Object) : void
      {
         var picStr:String = null;
         var obj:Object = param1;
         picStr = XmlManager.heroTemplete.children().(@htid == obj.role).attribute("headId");
         this.grapUserIcon.setData(UrlManager.getHeroCopyFace(picStr));
         if(obj.king == 1)
         {
            this.luckyIcon.visible = true;
         }
         else
         {
            this.luckyIcon.visible = false;
         }
         this.nameLb.x = this.grapUserIcon.x + 60;
         this.goldNum.text = "" + obj.number + Globalization.getString("Gl.43");
         this.nameLb.text = obj.uname + "";
         this.goldNum.text = obj.totalGold + Globalization.getString("Gl.43");
      }
   }
}

