package redpaper.uicomp
{
   import flash.events.MouseEvent;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.label.Label;
   
   public class SingleFriendItem extends UISprite
   {
      
      private var lvlb:Label;
      
      private var nameLb:Label;
      
      public var fuid:int;
      
      private var clostBtn:ImgButton;
      
      public function SingleFriendItem()
      {
         super();
         this.lvlb = new Label("",TextFormatLib.format_0xffed89_12px);
         addChild(this.lvlb);
         this.nameLb = new Label("",TextFormatLib.format_0xffed89_12px);
         addChild(this.nameLb);
         this.clostBtn = new ImgButton(UIManager.getMultiUISkin("RedFriendCloseBtn"));
         addChild(this.clostBtn);
         this.clostBtn.addEventListener(MouseEvent.CLICK,this.removeFriendHandler);
      }
      
      public function updataLb(param1:Object) : void
      {
         this.lvlb.text = param1.lv;
         this.nameLb.text = param1.uname;
         this.nameLb.x = this.lvlb.x + this.lvlb.width + 10;
         this.nameLb.y = this.lvlb.y;
         this.clostBtn.x = this.nameLb.x + this.nameLb.width + 6;
         this.clostBtn.y = this.nameLb.y + 3;
         this.fuid = param1.uId;
      }
      
      private function removeFriendHandler(param1:MouseEvent) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.REAMOVE_REDPAPER_FRIEND,this.fuid);
      }
   }
}

