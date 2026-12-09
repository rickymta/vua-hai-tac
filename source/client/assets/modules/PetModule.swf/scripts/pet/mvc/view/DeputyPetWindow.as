package pet.mvc.view
{
   import game.data.MainData;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.tab.TabPane;
   import mmo.ui.control.window.PopUpWindow;
   import pet.mvc.mediator.DeputyPetMediator;
   import pet.mvc.view.deputyCompound.CompoundPane;
   import pet.mvc.view.deputyCompound.PetDeputList;
   import pet.mvc.view.deputyCompound.PetDescInfo;
   import pet.mvc.view.deputyCompound.PetList;
   import pet.mvc.view.deputyCompound.PetListWin;
   import pet.mvc.view.petInfo.PetDeputInfoPane;
   import pet.mvc.view.petInfo.PetInfoImgPane;
   import pet.mvc.view.petInfo.PetQualityReiforceWin;
   import util.Globalization;
   
   public class DeputyPetWindow extends PopUpWindow
   {
      
      public var tab:TabPane;
      
      public var petList:PetList;
      
      public var bePetList:PetList;
      
      public var compoundPetPane:CompoundPane;
      
      public var petListWin:PetListWin;
      
      public var petShowInfo:PetInfoImgPane;
      
      public var petShowFishInfo:PetQualityReiforceWin;
      
      public var petDescWin:PetDescInfo;
      
      public var leftPetList:PetDeputList;
      
      public var rightPetList:PetDeputList;
      
      public var middlePetDeput:PetDeputInfoPane;
      
      public function DeputyPetWindow()
      {
         super(717,437);
         this.isLive = false;
         setTitleImageData(UIManager.getUISkin("deputy_petModule").bitmapData);
         var _loc1_:UISkin = UIManager.getUISkin("tab_bg");
         pane.addChild(_loc1_);
         this.tab = new TabPane([Globalization.getString("deputyPet.29"),Globalization.getString("deputyPet.30"),Globalization.getString("deputyPet.67")],0,75,20);
         this.tab.Gap = 0;
         this.tab.x = 12;
         this.tab.y = 20;
         pane.addChild(this.tab);
         _loc1_.setSize(310,this.tab.height);
         _loc1_.x = -2;
         _loc1_.y = -5;
         this.compoundPetPane = new CompoundPane();
         this.compoundPetPane.x = 120;
         this.compoundPetPane.y = 4;
         this.tab.addToTab(this.compoundPetPane,0);
         this.petList = new PetList();
         this.petList.x = -8;
         this.petList.y = 4;
         this.tab.addToTab(this.petList,0);
         this.bePetList = new PetList();
         this.bePetList.x = 566;
         this.bePetList.y = 4;
         this.tab.addToTab(this.bePetList,0);
         this.inSprite();
         AppFacade.instance.registerMediator(new DeputyPetMediator(this));
      }
      
      public function inSprite() : void
      {
         this.petListWin = new PetListWin();
         this.petListWin.x = -8;
         this.petListWin.y = 4;
         this.tab.addToTab(this.petListWin,1);
         this.petShowInfo = new PetInfoImgPane();
         this.petShowInfo.x = 145;
         this.petShowInfo.y = -32;
         this.tab.addToTab(this.petShowInfo,1);
         this.petShowFishInfo = new PetQualityReiforceWin();
         this.petShowFishInfo.x = 530;
         this.petShowFishInfo.y = 19;
         this.tab.addToTab(this.petShowFishInfo,1);
         this.petDescWin = new PetDescInfo();
         this.petDescWin.x = 20;
         this.petDescWin.y = 257;
         this.petShowInfo.addChild(this.petDescWin);
         this.leftPetList = new PetDeputList();
         this.leftPetList.x = -8;
         this.leftPetList.y = 2;
         this.tab.addToTab(this.leftPetList,2);
         this.middlePetDeput = new PetDeputInfoPane();
         this.middlePetDeput.x = 155;
         this.middlePetDeput.y = 2;
         this.tab.addToTab(this.middlePetDeput,2);
         this.rightPetList = new PetDeputList();
         this.rightPetList.x = 530;
         this.rightPetList.y = 2;
         this.tab.addToTab(this.rightPetList,2);
      }
      
      override public function dispose() : void
      {
         if(MainData.getInstance().petDeputyData.cd_status == "F")
         {
            AppFacade.instance.sendNotification(NoticeConst.CS_DEPUT_PET_INFORM,1);
         }
         else
         {
            AppFacade.instance.sendNotification(NoticeConst.CS_DEPUT_PET_INFORM,0);
         }
         super.dispose();
         AppFacade.instance.removeMediator(DeputyPetMediator.NAME);
      }
   }
}

