package gemExplore.view
{
   import flash.events.Event;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import gemExplore.mediator.GemTopspeedExploreMediator;
   import gemExplore.view.ui.ExploreTopSpeedUI;
   import mmo.ui.control.window.PopUpWindow;
   
   public class ExploreTopSpeedWindow extends PopUpWindow
   {
      
      public static var bellyCollection:Array;
      
      public static const NAME:String = "EXPLORETOPSPEEDWINDOW_NAME";
      
      public static var SAVE_KEY:String = "gemTopSpeedExploreKey";
      
      public static var SAVE_INFO:Array = [0,0,0];
      
      public static var MIN_LIMITSTAR:int = 5;
      
      public static const TOPSPEEDEXPLORE_NEEDLEVEL:int = 50;
      
      public static var isTopSpeedExplore:Boolean = false;
      
      public static var isNormalSave:Boolean = true;
      
      public static var initSetArray:Array = [];
      
      public static var newSetArray:Array = [];
      
      public var ui:ExploreTopSpeedUI;
      
      public function ExploreTopSpeedWindow()
      {
         super(320,310);
         this.isLive = false;
         this.setTitleImageData(UIManager.getUISkin("TopspeedTitle").bitmapData);
         if(!this.ui)
         {
            this.ui = new ExploreTopSpeedUI();
            this.ui.x = 5;
            pane.addChild(this.ui);
         }
         AppFacade.instance.registerMediator(new GemTopspeedExploreMediator(this));
      }
      
      override protected function onExitBtnClick(param1:Event) : void
      {
         this.ui.dispatchEvent(new Event(ExploreTopSpeedUI.CLOSE_EVENT));
      }
      
      override public function dispose() : void
      {
         super.dispose();
         AppFacade.instance.removeMediator(GemTopspeedExploreMediator.NAME);
      }
   }
}

