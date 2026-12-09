package tavern.mvc.view
{
   import flash.display.Bitmap;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.data.group.HeroDataUtil;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import game.xmlParsers.pretigeHero.RecruitHeroData;
   import mmo.Core;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.Icon;
   import mmo.ui.control.ClickOutEventUISprite;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import util.Globalization;
   
   public class TavernDialogHeroWin extends ClickOutEventUISprite
   {
      
      private var txt_name:Label;
      
      private var head:Icon;
      
      private var txt_cont:Label;
      
      private var sp:Sprite;
      
      public var mouseBmp:Bitmap;
      
      private var mouseFrm:int = 6;
      
      private var mouseKey:int;
      
      private var mousebmpKey:String = "talkmouse1";
      
      public function TavernDialogHeroWin()
      {
         super();
         var _loc1_:UISkin = UIManager.getUISkin("duihua_bg");
         _loc1_.setSize(556,150);
         addChild(_loc1_);
         this.txt_name = new Label("",TextFormatLib.format_0xFFB932_14px,[FilterLib.glow_0x272727]);
         this.txt_name.autoSize = "center";
         this.txt_name.x = 46;
         this.txt_name.y = 6;
         this.txt_name.width = 100;
         addChild(this.txt_name);
         _loc1_ = UIManager.getUISkin("icon_bg");
         _loc1_.x = 15;
         _loc1_.y = 36;
         addChild(_loc1_);
         this.head = new Icon();
         this.head.x = 15;
         this.head.y = 36;
         addChild(this.head);
         this.txt_cont = new Label("",TextFormatLib.format_0xfff5ce_14px,[FilterLib.glow_0x272727]);
         this.txt_cont.x = 98;
         this.txt_cont.y = 42;
         this.txt_cont.multiline = true;
         this.txt_cont.wordWrap = true;
         this.txt_cont.width = 426;
         addChild(this.txt_cont);
         this.mouseBmp = new Bitmap();
         addChild(this.mouseBmp);
         this.mouseBmp.x = 416;
         this.mouseBmp.y = 110;
         this.sp = new Sprite();
         this.sp.x = 450;
         this.sp.y = 126;
         this.sp.buttonMode = true;
         addChild(this.sp);
         var _loc2_:Button = new Button("",null,15,UIManager.getMultiUISkin("btn_CD"));
         this.sp.addChild(_loc2_);
         var _loc3_:Label = new Label(Globalization.dianjiguanbi,TextFormatLib.format_0xffb932_12px,[FilterLib.glow_0x272727]);
         _loc3_.x = 20;
         _loc3_.y = -3;
         _loc3_.selectable = false;
         this.sp.addChild(_loc3_);
         addEventListener(ClickOutEventUISprite.CLICK_OUT_SIDE,this.clickSelfHandler);
         addEventListener(MouseEvent.CLICK,this.clickSelfHandler);
         addEventListener(Event.ADDED_TO_STAGE,this.addedHandler);
      }
      
      private function addedHandler(param1:Event) : void
      {
         removeEventListener(Event.ADDED_TO_STAGE,this.addedHandler);
         this.runMouse();
      }
      
      private function runMouse() : void
      {
         var start:Function = null;
         start = function():void
         {
            mousebmpKey = mousebmpKey == "talkmouse1" ? "talkmouse2" : "talkmouse1";
            mouseBmp.bitmapData = UIManager.getUISkin(mousebmpKey).bitmapData;
         };
         this.stopMouse();
         this.mouseKey = Core.frameAdv.setInterval(this.mouseFrm,start);
      }
      
      private function stopMouse() : void
      {
         Core.frameAdv.clearForId(this.mouseKey);
         this.mouseKey = 0;
      }
      
      private function clickSelfHandler(param1:Event) : void
      {
         this.stopMouse();
         parent && parent.removeChild(this);
         removeEventListener(ClickOutEventUISprite.CLICK_OUT_SIDE,this.clickSelfHandler);
         removeEventListener(MouseEvent.CLICK,this.clickSelfHandler);
      }
      
      public function setData(param1:RecruitHeroData) : void
      {
         this.txt_name.text = param1.name;
         this.head.setData(UrlManager.getHeroUrl(HeroDataUtil.indexHeroBigHeadImgBytid(param1.htid)));
         this.txt_cont.text = param1.dialog;
      }
   }
}

