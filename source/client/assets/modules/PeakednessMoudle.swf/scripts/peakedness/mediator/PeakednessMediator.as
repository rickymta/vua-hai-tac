package peakedness.mediator
{
   import flash.events.Event;
   import game.data.PirateMediator;
   import game.events.BaseEvent;
   import game.mvc.NoticeConst;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.event.TabEvent;
   import org.puremvc.as3.interfaces.INotification;
   import peakedness.command.PeakednessCommand;
   import peakedness.proxy.PeakednessProxy;
   import peakedness.view.PeakednessWindow;
   import peakedness.view.PopularDegreePrizeExchangeWin;
   import peakedness.view.PopularDegreeWindow;
   import peakedness.view.RechargePrizeExchangeWin;
   import peakedness.view.RechargeWindow;
   import peakedness.view.WorldPeakFirendPrizeExchangeWin;
   import peakedness.view.WorldpeakfriendWindow;
   
   public class PeakednessMediator extends PirateMediator
   {
      
      public static const NAME:String = "PeakednessMediator";
      
      public function PeakednessMediator(param1:Object = null)
      {
         super(NAME,param1);
         this.getView().showHander = this.show;
         this.getView().tab.addEventListener(TabEvent.Tab_IndexChange,this.onPrizeTabChange);
         this.getView().rechargeWin.addEventListener(RechargeWindow.RECHARGEWINDOW,this.rechargeWinHandler);
         this.getView().popularDegreeWin.addEventListener(PopularDegreeWindow.POPULARDEGREEWINDOW,this.rechargeWinHandler);
         this.getView().worldpeakfriend.addEventListener(WorldpeakfriendWindow.WORLDPEAKFRIENDWINDOW,this.rechargeWinHandler);
      }
      
      private function rechargeWinHandler(param1:BaseEvent) : void
      {
         var _loc2_:String = this.getShopType(this.getView().tab.selectedIndex);
         facade.sendNotification(NoticeConst.CS_EXCHANGESHOP_EXITEM,[_loc2_,param1.data]);
      }
      
      private function onPrizeTabChange(param1:Event) : void
      {
         var _loc2_:String = this.getShopType(this.getView().tab.selectedIndex);
         facade.sendNotification(NoticeConst.CS_PEAKEDNESS_GETINFO,_loc2_);
      }
      
      public function show(param1:Object) : void
      {
         var _loc2_:String = this.getShopType(this.getView().tab.selectedIndex);
         facade.sendNotification(NoticeConst.CS_PEAKEDNESS_GETINFO,_loc2_);
      }
      
      private function getShopType(param1:int) : String
      {
         var _loc2_:String = "";
         if(param1 == 0)
         {
            _loc2_ = "worldpeakchargeshop";
         }
         else if(param1 == 1)
         {
            _loc2_ = "worldpeakpopularshop";
         }
         else
         {
            _loc2_ = "worldpeakfriendshop";
         }
         return _loc2_;
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Object = null;
         switch(param1.getName())
         {
            case NoticeConst.SC_PEAKEDNESS_GETINFO:
               if(this.getView().tab.selectedIndex == 0)
               {
                  _loc2_ = param1.getBody();
                  this.getView().rechargeWin.setData(_loc2_);
                  if(PopUpCenter.containsWin(RechargePrizeExchangeWin.NAME))
                  {
                     PopUpCenter.removePopUp(RechargePrizeExchangeWin.NAME);
                  }
               }
               else if(this.getView().tab.selectedIndex == 1)
               {
                  _loc2_ = param1.getBody();
                  this.getView().popularDegreeWin.setData(_loc2_);
                  if(PopUpCenter.containsWin(PopularDegreePrizeExchangeWin.NAME))
                  {
                     PopUpCenter.removePopUp(PopularDegreePrizeExchangeWin.NAME);
                  }
               }
               else
               {
                  _loc2_ = param1.getBody();
                  this.getView().worldpeakfriend.setData(_loc2_);
                  if(PopUpCenter.containsWin(WorldPeakFirendPrizeExchangeWin.NAME))
                  {
                     PopUpCenter.removePopUp(WorldPeakFirendPrizeExchangeWin.NAME);
                  }
               }
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_PEAKEDNESS_GETINFO];
      }
      
      override public function onRegister() : void
      {
         facade.registerProxy(new PeakednessProxy());
         facade.registerCommand(NoticeConst.CS_PEAKEDNESS_GETINFO,PeakednessCommand);
         facade.registerCommand(NoticeConst.CS_EXCHANGESHOP_EXITEM,PeakednessCommand);
      }
      
      override public function onRemove() : void
      {
         facade.removeCommand(NoticeConst.CS_PEAKEDNESS_GETINFO);
         facade.removeCommand(NoticeConst.CS_EXCHANGESHOP_EXITEM);
      }
      
      public function getView() : PeakednessWindow
      {
         return this.viewComponent as PeakednessWindow;
      }
   }
}

