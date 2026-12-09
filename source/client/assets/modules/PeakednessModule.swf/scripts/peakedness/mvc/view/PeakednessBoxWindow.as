package peakedness.mvc.view
{
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.window.PopUpWindow;
   import peakedness.mvc.mediator.PeakednessBoxMediator;
   
   public class PeakednessBoxWindow extends PopUpWindow
   {
      
      public var btn_play:ImgButton;
      
      public var btn_pertner:ImgButton;
      
      public function PeakednessBoxWindow()
      {
         super(720,445);
         AppFacade.instance.registerMediator(new PeakednessBoxMediator(this));
         this.initUI();
      }
      
      private function initUI() : void
      {
         var _loc2_:ImgButton = null;
         setTitleImageData(UIManager.getUISkin("tf_max").bitmapData,-33);
         var _loc1_:UISkin = addChild(UIManager.getUISkin("text_bg_19")) as UISkin;
         _loc1_.setSize(707,400);
         _loc1_.x = 7;
         _loc1_.y = 36;
         _loc2_ = addChild(new ImgButton(UIManager.getMultiUISkin("peakednessLeftArrow"))) as ImgButton;
         _loc2_.x = 25;
         _loc2_.y = 200;
         _loc2_ = addChild(new ImgButton(UIManager.getMultiUISkin("peakednessRightArrow"))) as ImgButton;
         _loc2_.x = 680;
         _loc2_.y = 200;
         _loc1_ = addChild(UIManager.getUISkin("img_entrance")) as UISkin;
         _loc1_.x = 20;
         _loc1_.y = 30;
         this.btn_play = addChild(new ImgButton(UIManager.getMultiUISkin("btn_goPlay"))) as ImgButton;
         this.btn_play.x = _loc1_.x + (_loc1_.width - this.btn_play.width) / 2;
         this.btn_play.y = 378;
         _loc1_ = addChild(UIManager.getUISkin("tf_mountain")) as UISkin;
         _loc1_.x = 81;
         _loc1_.y = 56;
         _loc1_ = addChild(UIManager.getUISkin("img_pertner")) as UISkin;
         _loc1_.x = 255;
         _loc1_.y = 48;
         this.btn_pertner = addChild(new ImgButton(UIManager.getMultiUISkin("btn_goPlay"))) as ImgButton;
         this.btn_pertner.x = _loc1_.x + (_loc1_.width - this.btn_pertner.width) / 2;
         this.btn_pertner.y = 378;
         _loc1_ = addChild(UIManager.getUISkin("tf_text_open")) as UISkin;
         _loc1_.x = this.btn_pertner.x + (this.btn_pertner.width - _loc1_.width) / 2;
         _loc1_.y = 66;
         _loc1_ = addChild(UIManager.getUISkin("img_unEntrance")) as UISkin;
         _loc1_.x = 450;
         _loc1_.y = 30;
         _loc2_ = addChild(new ImgButton(UIManager.getMultiUISkin("btn_goPlay"))) as ImgButton;
         _loc2_.x = _loc1_.x + (_loc1_.width - this.btn_play.width) / 2;
         _loc2_.y = 378;
         _loc2_.enabled = false;
         _loc1_ = addChild(UIManager.getUISkin("tf_warting")) as UISkin;
         _loc1_.x = _loc2_.x + (_loc2_.width - _loc1_.width) / 2;
         _loc1_.y = 56;
      }
      
      override public function dispose() : void
      {
         AppFacade.instance.removeMediator(PeakednessBoxMediator.NAME);
         super.dispose();
      }
   }
}

