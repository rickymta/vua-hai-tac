package partnerTrialRank.mvc.view
{
   import com.greensock.TweenMax;
   import flash.events.MouseEvent;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.module.IModulePart;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.ImgButton;
   import partnerTrialRank.mvc.mediator.PartnerTrialRankMediator;
   import partnerTrialRank.mvc.view.rank.TrialRankPane;
   
   public class PartnerTrialRankView extends UISprite implements IModulePart
   {
      
      public var showHandler:Function;
      
      public var closeHandler:Function;
      
      public var btn_hide:ImgButton;
      
      public var btn_open:ImgButton;
      
      public var rank_pane:TrialRankPane;
      
      public function PartnerTrialRankView()
      {
         super();
         this.btn_hide = new ImgButton(UIManager.getMultiUISkin("btn_openUp"));
         this.btn_hide.buttonMode = true;
         addChild(this.btn_hide);
         this.btn_open = new ImgButton(UIManager.getMultiUISkin("btn_packUp"));
         this.btn_open.buttonMode = true;
         this.btn_open.visible = false;
         addChild(this.btn_open);
         this.rank_pane = new TrialRankPane();
         this.rank_pane.y = this.btn_hide.x + this.btn_hide.height;
         addChild(this.rank_pane);
         this.btn_hide.x = this.btn_open.x = this.rank_pane.width - this.btn_hide.width;
         this.btn_hide.addEventListener(MouseEvent.CLICK,this.hidePanel_Handler);
         this.btn_open.addEventListener(MouseEvent.CLICK,this.showPanel_Handler);
         AppFacade.instance.registerMediator(new PartnerTrialRankMediator(this));
      }
      
      override public function dispose() : void
      {
         super.dispose();
         AppFacade.instance.removeMediator(PartnerTrialRankMediator.NAME);
      }
      
      public function show(param1:Object) : void
      {
         this.showHandler && this.showHandler(param1);
      }
      
      public function close() : void
      {
         this.closeHandler && this.closeHandler();
      }
      
      public function get posWidth() : Number
      {
         return this.rank_pane.width;
      }
      
      private function hidePanel_Handler(param1:MouseEvent) : void
      {
         this.btn_hide.removeEventListener(MouseEvent.CLICK,this.showPanel_Handler);
         TweenMax.allTo([this.rank_pane],0.2,{
            "x":this.rank_pane.width,
            "onComplete":this.tweenHidePanel
         });
      }
      
      private function showPanel_Handler(param1:MouseEvent) : void
      {
         this.btn_open.removeEventListener(MouseEvent.CLICK,this.showPanel_Handler);
         TweenMax.allTo([this.rank_pane],0.2,{
            "x":0,
            "onComplete":this.tweenShowPanel
         });
      }
      
      private function tweenHidePanel() : void
      {
         this.btn_hide.visible = false;
         this.btn_open.visible = true;
         this.btn_open.addEventListener(MouseEvent.CLICK,this.showPanel_Handler);
      }
      
      private function tweenShowPanel() : void
      {
         this.btn_open.visible = false;
         this.btn_hide.visible = true;
         this.btn_hide.addEventListener(MouseEvent.CLICK,this.hidePanel_Handler);
      }
   }
}

