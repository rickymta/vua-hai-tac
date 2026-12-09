package manlymodule.mvc.view.components
{
   import flash.events.MouseEvent;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.progressBar.ManlyProgressBar;
   import util.Globalization;
   
   public class ManlyPropertyBarComp extends UISprite
   {
      
      public var proNumLb:Label;
      
      public var proId:int;
      
      public var minBtn:Button;
      
      public var pusBtn:Button;
      
      public var maxBtn:Button;
      
      public var proBar:ManlyProgressBar;
      
      public var proValueLb:Label;
      
      public function ManlyPropertyBarComp(param1:int, param2:String, param3:String, param4:String)
      {
         super();
         this.proId = param1;
         this.initUI(param2,param3,param4);
      }
      
      private function initUI(param1:String, param2:String, param3:String) : void
      {
         this.proBar = new ManlyProgressBar("",125,UIManager.getUISkin(param2),UIManager.getUISkin(param3));
         addChild(this.proBar);
         this.proBar.fixBarTxtXY(0,-2);
         this.proBar.y = 10;
         this.proNumLb = new Label(param1,TextFormatLib.format_0xFFB932_12px);
         this.proNumLb.x = this.proBar.x + 15;
         this.proNumLb.y = this.proBar.y + 15;
         this.minBtn = new Button("",null,69,UIManager.getMultiUISkin("minus"));
         this.minBtn.x = this.proBar.x + 170;
         this.minBtn.y = this.proBar.y + this.proBar.y - 5;
         addChild(this.minBtn);
         this.minBtn.visible = false;
         this.pusBtn = new Button("",null,69,UIManager.getMultiUISkin("manlyBtn"));
         this.pusBtn.x = this.minBtn.x - 59;
         this.pusBtn.y = this.minBtn.y - 8;
         addChild(this.pusBtn);
         this.maxBtn = new Button(Globalization.getString("user.2"),null,50,UIManager.getMultiUISkin("button2"));
         this.maxBtn.x = this.pusBtn.x + 50;
         this.maxBtn.y = this.pusBtn.y;
         this.maxBtn.setTextOffset(0,-1);
         addChild(this.maxBtn);
         this.proValueLb = new Label("",TextFormatLib.format_0x00FF00_12px);
         this.proValueLb.x = this.proBar.x;
         this.proValueLb.y = this.proBar.y;
         this.proValueLb.width = 190;
         this.proValueLb.autoSize = "center";
         addChild(this.proValueLb);
         this.proValueLb.visible = false;
         this.addEvent();
      }
      
      private function addEvent() : void
      {
         this.minBtn.addEventListener(MouseEvent.CLICK,this.minHandler);
         this.pusBtn.addEventListener(MouseEvent.CLICK,this.pusHandler);
         this.maxBtn.addEventListener(MouseEvent.CLICK,this.maxHandler);
      }
      
      private function minHandler(param1:MouseEvent) : void
      {
         var _loc2_:int = int(param1.currentTarget.parent.proId);
         var _loc3_:int = 1;
         AppFacade.instance.sendNotification(NoticeConst.CHANGE_PROPER_VALUE,{
            "type":_loc3_,
            "id":_loc2_
         });
      }
      
      private function pusHandler(param1:MouseEvent) : void
      {
         var _loc2_:int = int(param1.currentTarget.parent.proId);
         var _loc3_:int = 2;
         AppFacade.instance.sendNotification(NoticeConst.CHANGE_PROPER_VALUE,{
            "type":_loc3_,
            "id":_loc2_
         });
      }
      
      private function maxHandler(param1:MouseEvent) : void
      {
         var _loc2_:int = int(param1.currentTarget.parent.proId);
         var _loc3_:int = 3;
         AppFacade.instance.sendNotification(NoticeConst.CHANGE_PROPER_VALUE,{
            "type":_loc3_,
            "id":_loc2_
         });
      }
      
      override public function dispose() : void
      {
         this.removeEvent();
         super.dispose();
      }
      
      private function removeEvent() : void
      {
         this.minBtn.removeEventListener(MouseEvent.CLICK,this.minHandler);
         this.pusBtn.removeEventListener(MouseEvent.CLICK,this.pusHandler);
         this.maxBtn.removeEventListener(MouseEvent.CLICK,this.maxHandler);
      }
   }
}

