package collections.view
{
   import collections.mediator.CollectionsMediator;
   import collections.proxy.CollectionProxy;
   import collections.view.dress.DressCollectionPane;
   import collections.view.hero.HeroCollectionPane;
   import collections.view.mount.MountCollectionPane;
   import collections.view.pet.PetCollectionPane;
   import flash.events.Event;
   import game.data.collections.CollectionModel;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.tab.TabPane;
   import mmo.ui.control.window.PopUpWindow;
   import mmo.ui.event.TabEvent;
   import util.Globalization;
   
   public class CollectionsWindow extends PopUpWindow
   {
      
      public var tab:TabPane;
      
      public var dongDoiPane:HeroCollectionPane;
      
      public var thuCuoiPane:MountCollectionPane;
      
      public var dressPane:DressCollectionPane;
      
      public var petPane:PetCollectionPane;
      
      private var currentPane:CollectionPane;
      
      public function CollectionsWindow()
      {
         super(980,656,UIManager.getUISkin("collections.bg"));
         this.closeBtn.setSize(40,21);
         this.closeBtn.x = 905;
         this.closeBtn.y = 13;
         this.dongDoiPane = new HeroCollectionPane();
         addChild(this.dongDoiPane);
         this.thuCuoiPane = new MountCollectionPane();
         addChild(this.thuCuoiPane);
         this.dressPane = new DressCollectionPane();
         addChild(this.dressPane);
         this.petPane = new PetCollectionPane();
         addChild(this.petPane);
         var _tab_bg:UISkin = UIManager.getUISkin("tab_bg");
         addChild(_tab_bg);
         this.tab = new TabPane([Globalization.getString("collections.2"),Globalization.getString("collections.3"),Globalization.getString("collections.4"),Globalization.getString("collections.5")],0,75,20);
         this.tab.Gap = 0;
         this.tab.x = 244;
         this.tab.y = 69;
         addChild(this.tab);
         this.tab.addEventListener(TabEvent.Tab_IndexChange,this.changeTabHandler);
         _tab_bg.setSize(310,this.tab.height);
         _tab_bg.x = 244;
         _tab_bg.y = 45;
         this.tab.selectedIndex = 0;
         this.showHander = this.onDisplayed;
         AppFacade.instance.registerMediator(new CollectionsMediator(this));
      }
      
      public function setData(data:CollectionModel) : void
      {
         this.dongDoiPane.setData(data.hero);
         this.petPane.setData(data.pet);
         this.dressPane.setData(data.dress);
         this.thuCuoiPane.setData(data.mount);
      }
      
      public function updateActivation(collectionId:int) : void
      {
         this.dongDoiPane.updateActivation(collectionId);
         this.petPane.updateActivation(collectionId);
         this.dressPane.updateActivation(collectionId);
         this.thuCuoiPane.updateActivation(collectionId);
      }
      
      public function refreshTeamAttributes() : void
      {
         this.currentPane.refreshTeamAttributes();
      }
      
      private function onDisplayed(obj:Object) : void
      {
         var proxy:CollectionProxy = AppFacade.instance.retrieveProxy(CollectionProxy.NAME) as CollectionProxy;
         proxy.getInfo();
      }
      
      private function changeTabHandler(param1:Event) : void
      {
         this.dongDoiPane.visible = false;
         this.thuCuoiPane.visible = false;
         this.dressPane.visible = false;
         this.petPane.visible = false;
         switch(this.tab.selectedIndex)
         {
            case 0:
               CollectionProxy.collectionModel.currentType = 1;
               this.dongDoiPane.visible = true;
               this.currentPane = this.dongDoiPane;
               break;
            case 1:
               CollectionProxy.collectionModel.currentType = 4;
               this.thuCuoiPane.visible = true;
               this.currentPane = this.thuCuoiPane;
               break;
            case 2:
               CollectionProxy.collectionModel.currentType = 2;
               this.dressPane.visible = true;
               this.currentPane = this.dressPane;
               break;
            case 3:
               CollectionProxy.collectionModel.currentType = 3;
               this.petPane.visible = true;
               this.currentPane = this.petPane;
         }
      }
      
      override public function dispose() : void
      {
         AppFacade.instance.sendNotification(NoticeConst.REFRESH_ALL_HERO_PROPERTY);
         super.dispose();
         AppFacade.instance.removeMediator(CollectionsMediator.NAME);
      }
      
      override public function get width() : Number
      {
         return 980 + 212 / 2;
      }
      
      override public function get height() : Number
      {
         return 656;
      }
   }
}

