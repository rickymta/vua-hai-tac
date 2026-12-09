package game.modules.user.mediator
{
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.data.openSwitch.OpenSwitchEnum;
   import game.modules.user.view.HeroInfoBoard.HeroesInfoMainPanel;
   import game.mvc.AppFacade;
   import org.puremvc.as3.interfaces.INotification;
   
   public class HeroesInfoMediator extends PirateMediator
   {
      
      public static const NAME:String = "game.modules.user.mediator.HeroesInfoMediator";
      
      public static const REFRESH_HERO_FRIENDS_LIST:String = "refresHeroPanelHeroList";
      
      public static const REFRESH_HERO_FRIENDS_LIST_KEEP_SELECT:String = "REFRESH_HERO_FRIENDS_LIST_KEEP_SELECT";
      
      public static const REFRESH_HERO_PREPERTY:String = "refreshHeroPanelProperty";
      
      public static const REFRESH_HERO_BAG:String = "HeroesInfoMediator";
      
      public static const REFRESH_HERO_SELECTES_CHANGE:String = "REFRESH_HERO_SELECTES_CHANGE";
      
      public static const HERO_PANNEL_EXCHANGE_EQUIP_SUCCESS:String = "HERO_PANNEL_EXCHANGE_EQUIP_SUCCESS";
      
      public var refresh:Boolean = true;
      
      public function HeroesInfoMediator(param1:Object = null)
      {
         super(NAME,param1);
      }
      
      override public function getViewComponent() : Object
      {
         if(viewComponent == null)
         {
            viewComponent = new HeroesInfoMainPanel();
         }
         return viewComponent;
      }
      
      override public function onRegister() : void
      {
         if(!AppFacade.instance.hasMediator(HeroPropertyOfFriendsPanelMediator.NAME))
         {
            AppFacade.instance.registerMediator(new HeroPropertyOfFriendsPanelMediator());
         }
         if(!AppFacade.instance.hasMediator(HeroListOFriendsPanelMediator.NAME))
         {
            AppFacade.instance.registerMediator(new HeroListOFriendsPanelMediator());
         }
         if(!AppFacade.instance.hasMediator(HeroBagEquipmentsOfFrendsPanelMediator.NAME))
         {
            AppFacade.instance.registerMediator(new HeroBagEquipmentsOfFrendsPanelMediator());
         }
      }
      
      override public function onRemove() : void
      {
      }
      
      override public function listNotificationInterests() : Array
      {
         return [OpenSwitchEnum.getNoticeName(OpenSwitchEnum.step45),OpenSwitchEnum.getNoticeName(OpenSwitchEnum.step61)];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case OpenSwitchEnum.getNoticeName(OpenSwitchEnum.step45):
               this.getViewComponent().showTreasure();
               break;
            case OpenSwitchEnum.getNoticeName(OpenSwitchEnum.step61):
               this.getViewComponent().showElement();
         }
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().ownFormationsData,MainData.getInstance().shipData,MainData.getInstance().techData,MainData.getInstance().bagData,MainData.getInstance().groupData,MainData.getInstance().petGroupData];
      }
      
      public function checkData(param1:Function) : void
      {
         this.checkDataAvialable(param1);
      }
   }
}

