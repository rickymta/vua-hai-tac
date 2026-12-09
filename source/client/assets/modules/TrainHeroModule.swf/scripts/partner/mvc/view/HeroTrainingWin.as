package partner.mvc.view
{
   import game.manager.UIManager;
   import game.modules.guide.manager.GuideManager;
   import game.modules.guide.step.Step;
   import game.mvc.AppFacade;
   import mmo.ui.control.window.PopUpWindow;
   import partner.mvc.mediator.HeroTrainingWinMediator;
   
   public class HeroTrainingWin extends PopUpWindow
   {
      
      public var heroList:HeroPanel;
      
      public var heroTraining:HeroTrainingPane;
      
      public var heroInfo:HeroInfoPanel;
      
      public function HeroTrainingWin()
      {
         super(680,482);
         isLive = true;
         setTitleImageData(UIManager.getUISkin("title_heroTrain").bitmapData);
         this.heroList = new HeroPanel();
         pane.addChild(this.heroList);
         this.heroTraining = new HeroTrainingPane();
         pane.addChild(this.heroTraining);
         this.heroTraining.x = 142;
         this.heroInfo = new HeroInfoPanel();
         pane.addChild(this.heroInfo);
         this.heroInfo.x = 490;
         this.initMediator();
      }
      
      private function initMediator() : void
      {
         AppFacade.instance.registerMediator(new HeroTrainingWinMediator(this));
      }
      
      override public function close() : void
      {
         super.close();
         GuideManager.getInstance().nextStep(Step.HEROTRAIN);
      }
   }
}

