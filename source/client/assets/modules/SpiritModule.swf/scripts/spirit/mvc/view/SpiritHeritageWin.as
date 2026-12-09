package spirit.mvc.view
{
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import mmo.ui.control.window.PopUpWindow;
   import spirit.mvc.mediator.SpiritHeritageMediator;
   import spirit.mvc.view.heritage.HeritageList;
   import spirit.mvc.view.heritage.HeritageMidPane;
   
   public class SpiritHeritageWin extends PopUpWindow
   {
      
      public var leftList:HeritageList;
      
      public var rightList:HeritageList;
      
      public var midPane:HeritageMidPane;
      
      public function SpiritHeritageWin()
      {
         super(770,435);
         this.isLive = false;
         setTitleImageData(UIManager.getUISkin("spiritHeritage_title").bitmapData);
         this.midPane = new HeritageMidPane();
         this.midPane.x = 145;
         this.midPane.y = 3;
         pane.addChild(this.midPane);
         this.leftList = new HeritageList();
         this.leftList.x = 10;
         this.leftList.y = 3;
         pane.addChild(this.leftList);
         this.rightList = new HeritageList();
         this.rightList.x = 625;
         this.rightList.y = 3;
         pane.addChild(this.rightList);
         AppFacade.instance.registerMediator(new SpiritHeritageMediator(this));
      }
      
      override public function dispose() : void
      {
         super.dispose();
         AppFacade.instance.removeMediator(SpiritHeritageMediator.NAME);
      }
   }
}

