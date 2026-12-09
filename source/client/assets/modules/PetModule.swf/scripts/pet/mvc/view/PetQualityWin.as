package pet.mvc.view
{
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.tab.TabPane;
   import mmo.ui.control.window.PopUpWindow;
   import pet.mvc.mediator.PetQualityMediator;
   import pet.mvc.view.qualityHeritage.HeritageList;
   import pet.mvc.view.qualityHeritage.HighQualityHeritagePane;
   import pet.mvc.view.qualityHeritage.QualityHeritagePane;
   import util.Globalization;
   
   public class PetQualityWin extends PopUpWindow
   {
      
      public var tab:TabPane;
      
      public var heritageList:HeritageList;
      
      public var beHeritageList:HeritageList;
      
      public var qualityHeritagePane:QualityHeritagePane;
      
      public var highHeritageList:HeritageList;
      
      public var highBeHeritageList:HeritageList;
      
      public var highQualityHeritagePane:HighQualityHeritagePane;
      
      public function PetQualityWin()
      {
         super(609,453);
         setTitleImageData(AssetManager.getImgData("petQualityTransfer_title"));
         var _loc1_:UISkin = UIManager.getUISkin("tab_bg");
         addChild(_loc1_);
         this.tab = new TabPane([Globalization.getString("petSys.131"),Globalization.getString("petSys.132")],0,75,20);
         this.tab.Gap = 0;
         this.tab.x = 17;
         this.tab.y = 50;
         addChild(this.tab);
         _loc1_.setSize(310,this.tab.height);
         _loc1_.x = 3;
         _loc1_.y = 25;
         this.heritageList = new HeritageList();
         this.heritageList.x = -8;
         this.heritageList.y = 3;
         this.tab.addToTab(this.heritageList,0);
         this.qualityHeritagePane = new QualityHeritagePane();
         this.qualityHeritagePane.x = 122;
         this.qualityHeritagePane.y = 3;
         this.tab.addToTab(this.qualityHeritagePane,0);
         this.beHeritageList = new HeritageList();
         this.beHeritageList.x = 462;
         this.beHeritageList.y = 3;
         this.tab.addToTab(this.beHeritageList,0);
         this.initSprite();
         AppFacade.instance.registerMediator(new PetQualityMediator(this));
      }
      
      public function initSprite() : void
      {
         this.highHeritageList = new HeritageList();
         this.highHeritageList.x = -8;
         this.highHeritageList.y = 3;
         this.tab.addToTab(this.highHeritageList,1);
         this.highQualityHeritagePane = new HighQualityHeritagePane();
         this.highQualityHeritagePane.x = 122;
         this.highQualityHeritagePane.y = 3;
         this.tab.addToTab(this.highQualityHeritagePane,1);
         this.highBeHeritageList = new HeritageList();
         this.highBeHeritageList.x = 462;
         this.highBeHeritageList.y = 3;
         this.tab.addToTab(this.highBeHeritageList,1);
      }
      
      override public function dispose() : void
      {
         super.dispose();
         AppFacade.instance.removeMediator(PetQualityMediator.NAME);
      }
   }
}

