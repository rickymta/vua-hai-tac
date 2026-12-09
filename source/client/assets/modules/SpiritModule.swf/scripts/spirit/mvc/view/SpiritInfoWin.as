package spirit.mvc.view
{
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.module.IModulePart;
   import mmo.Core;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.ImgButton;
   import spirit.mvc.mediator.SpiritInfoMediator;
   import spirit.mvc.view.info.InfoImagePane;
   import spirit.mvc.view.info.InfoPropertyPane;
   import spirit.mvc.view.info.InfoTrainingPane;
   
   public class SpiritInfoWin extends UISprite implements IModulePart
   {
      
      public var showHandler:Function;
      
      public var closeHandler:Function;
      
      public var btn_close:ImgButton;
      
      public var imagePane:InfoImagePane;
      
      public var propertyPane:InfoPropertyPane;
      
      public var trainingPane:InfoTrainingPane;
      
      public function SpiritInfoWin()
      {
         super();
         isLive = false;
         var _loc1_:UISkin = UIManager.getUISkin("info_bg_blue");
         _loc1_.setSize(400,520);
         addChild(_loc1_);
         this.btn_close = new ImgButton(UIManager.getMultiUISkin("btn_close1"));
         this.btn_close.x = _loc1_.width - this.btn_close.width - 3;
         this.btn_close.y = 3;
         addChild(this.btn_close);
         this.imagePane = new InfoImagePane();
         this.imagePane.x = 5;
         this.imagePane.y = 4;
         addChild(this.imagePane);
         this.propertyPane = new InfoPropertyPane();
         this.propertyPane.x = 183;
         this.propertyPane.y = 8;
         addChild(this.propertyPane);
         this.trainingPane = new InfoTrainingPane();
         this.trainingPane.x = 0;
         this.trainingPane.y = 244;
         addChild(this.trainingPane);
         AppFacade.instance.registerMediator(new SpiritInfoMediator(this));
      }
      
      override public function dispose() : void
      {
         super.dispose();
         AppFacade.instance.removeMediator(SpiritInfoMediator.NAME);
      }
      
      public function show(param1:Object) : void
      {
         this.showHandler && this.showHandler(param1);
         this.x = Core.stgW - this.width - 3;
         this.y = 72;
      }
      
      public function close() : void
      {
         this.closeHandler && this.closeHandler();
      }
   }
}

