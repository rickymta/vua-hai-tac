package game.modules.mainUI.view
{
   import flash.events.Event;
   import flash.text.TextFieldAutoSize;
   import game.manager.UIManager;
   import game.modules.mainUI.mediator.ReForceProgressMediator;
   import game.mvc.AppFacade;
   import game.mvc.module.IModulePart;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.progressBar.ProgressBar;
   
   public class StrengthenBarModule extends UISprite implements IModulePart
   {
      
      public var proBar:ProgressBar;
      
      public var rate_txt:Label;
      
      private var barBorder:UISkin;
      
      public var showHandler:Function;
      
      public var closeHandler:Function;
      
      public function StrengthenBarModule()
      {
         super();
         isLive = true;
         this.barBorder = UIManager.getUISkin("pro_bg_reforge");
         this.barBorder.width = 132;
         this.barBorder.x = 12;
         this.barBorder.y = 0;
         addChild(this.barBorder);
         this.proBar = new ProgressBar(UIManager.getUISkin("pro_green"),UIManager.getUISkin("pro_gray"),114);
         this.proBar.x = 21;
         this.proBar.y = 5;
         addChild(this.proBar);
         this.rate_txt = new Label("",TextFormatLib.format_0xFFFFFF_9px,[FilterLib.glow_0x272727]);
         this.rate_txt.autoSize = TextFieldAutoSize.CENTER;
         this.rate_txt.x = 16;
         this.rate_txt.y = 0;
         this.rate_txt.width = 112;
         addChild(this.rate_txt);
         AppFacade.instance.registerMediator(new ReForceProgressMediator(this));
         addEventListener(Event.ADDED_TO_STAGE,this.addToStageHandler);
      }
      
      private function addToStageHandler(param1:Event) : void
      {
         removeEventListener(Event.ADDED_TO_STAGE,this.addToStageHandler);
         this.x = stage.stageWidth - 149;
      }
      
      public function show(param1:Object) : void
      {
         this.showHandler && this.showHandler(param1);
      }
      
      public function close() : void
      {
         this.closeHandler && this.closeHandler();
      }
      
      override public function dispose() : void
      {
         AppFacade.instance.removeMediator(ReForceProgressMediator.NAME);
         super.dispose();
      }
   }
}

