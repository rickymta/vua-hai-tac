package scratch.view
{
   import flash.events.MouseEvent;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.ImgButton;
   
   public class ScratchBtnComp extends UISprite
   {
      
      public var singleBtn:ImgButton;
      
      public var allBtn:ImgButton;
      
      public var type:int;
      
      public var clickType:int;
      
      public function ScratchBtnComp(param1:String, param2:String, param3:int)
      {
         super();
         this.type = param3;
         this.singleBtn = new ImgButton(UIManager.getMultiUISkin(param1));
         this.allBtn = new ImgButton(UIManager.getMultiUISkin(param2));
         this.allBtn.x = this.singleBtn.x + 62;
         addChild(this.allBtn);
         addChild(this.singleBtn);
         this.singleBtn.addEventListener(MouseEvent.CLICK,this.singleHandler);
         this.allBtn.addEventListener(MouseEvent.CLICK,this.allHandler);
      }
      
      private function singleHandler(param1:MouseEvent) : void
      {
         this.clickType = 1;
         this.sendClick();
      }
      
      private function allHandler(param1:MouseEvent) : void
      {
         this.clickType = 2;
         this.sendClick();
      }
      
      private function sendClick() : void
      {
         AppFacade.instance.sendNotification(NoticeConst.SCRATCH_CLICK_SCRATCHBTN,{
            "kindType":this.type,
            "cType":this.clickType
         });
      }
   }
}

