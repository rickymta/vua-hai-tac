package game.modules.user.mediator
{
   import flash.events.Event;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.data.group.HeroDataUtil;
   import game.modules.user.HeroSoulTansferStringConst;
   import game.modules.user.model.HeroSoulTransferConfigData;
   import game.modules.user.model.SoulTransferProxy;
   import game.modules.user.view.soulTransfer.HeroSoulTransferMainWindow;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.event.TabEvent;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   
   public final class HeroSoulTransferMediator extends PirateMediator
   {
      
      public static const NAME:String = "HeroSoulTransferMediator";
      
      public function HeroSoulTransferMediator()
      {
         super(NAME);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.UI_SOUL_TRNASFER_GO_COPY,NoticeConst.UI_SOUL_TRNASFER_SHOW_WINDOW,NoticeConst.UI_SOUL_TRNASFER_SUCCESS];
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().groupData,MainData.getInstance().userData,MainData.getInstance().tavernData,MainData.getInstance().ownFormationsData,MainData.getInstance().heroSoulTransferData,MainData.getInstance().heroCopyData];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:SoulTransferProxy = null;
         var _loc3_:HeroSoulTransferWindowMediator = null;
         var _loc4_:HeroSoulTransferConfigData = null;
         var _loc5_:HeroSoulTransferConfigData = null;
         var _loc6_:ModuleParams = null;
         var _loc7_:String = null;
         var _loc8_:String = null;
         switch(param1.getName())
         {
            case NoticeConst.UI_SOUL_TRNASFER_SUCCESS:
               this.ui.close();
               break;
            case NoticeConst.UI_SOUL_TRNASFER_SHOW_WINDOW:
               if(!AppFacade.instance.hasMediator(HeroSoulTransferWindowMediator.NAME))
               {
                  AppFacade.instance.registerMediator(new HeroSoulTransferWindowMediator());
               }
               _loc3_ = AppFacade.instance.retrieveMediator(HeroSoulTransferWindowMediator.NAME) as HeroSoulTransferWindowMediator;
               _loc3_.refreshWindow(param1.getBody() as HeroSoulTransferConfigData);
               break;
            case NoticeConst.UI_SOUL_TRNASFER_GO_COPY:
               _loc4_ = param1.getBody() as HeroSoulTransferConfigData;
               _loc2_ = AppFacade.instance.retrieveProxy(SoulTransferProxy.NAME) as SoulTransferProxy;
               if(_loc4_)
               {
                  if(_loc4_.recritedHero)
                  {
                     if(_loc4_.inTeam)
                     {
                        if(_loc4_.preNeedHeroid > 0)
                        {
                           _loc5_ = _loc2_.indexHeroSoulTransferConfigData(_loc4_.preNeedHeroid);
                        }
                        if(!_loc4_.transfered && (_loc4_.preNeedHeroid == 0 || _loc4_.preNeedHeroid > 0 && _loc5_.transfered))
                        {
                           _loc6_ = new ModuleParams(ModuleName.COPY_HeroChooseCopyWindow,ModuleParams.act_Open,{
                              "hid":_loc4_.needHeroTid,
                              "heroCopyID":_loc4_.needPastCopyid
                           },true,false);
                           AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,_loc6_);
                        }
                        else
                        {
                           sendNotification(NoticeConst.POP_TEXT_TIPS,{
                              "text":StringUtil.substitute(HeroSoulTansferStringConst.soulTransfer_23,HeroDataUtil.indexHeroNameBytid(_loc4_.preNeedHeroid)),
                              "textFormat":TextFormatLib.greenBig_14px
                           });
                        }
                     }
                     else
                     {
                        _loc7_ = StringUtil.substitute(HeroSoulTansferStringConst.soulTransfer_24,HeroDataUtil.indexHeroNameBytid(_loc4_.needHeroTid));
                        sendNotification(NoticeConst.POP_TEXT_TIPS,{
                           "text":_loc7_,
                           "textFormat":TextFormatLib.greenBig_14px
                        });
                     }
                  }
                  else
                  {
                     _loc8_ = StringUtil.substitute(HeroSoulTansferStringConst.soulTransfer_24,HeroDataUtil.indexHeroNameBytid(_loc4_.needHeroTid));
                     sendNotification(NoticeConst.POP_TEXT_TIPS,{
                        "text":_loc8_,
                        "textFormat":TextFormatLib.greenBig_14px
                     });
                  }
               }
         }
      }
      
      public function ini() : void
      {
         this.checkDataAvialable(this.onDataComplete);
      }
      
      private function onDataComplete() : void
      {
         var _loc1_:SoulTransferProxy = AppFacade.instance.retrieveProxy(SoulTransferProxy.NAME) as SoulTransferProxy;
         _loc1_.ini();
         this.addMainUI();
      }
      
      private function addMainUI() : void
      {
         if(PopUpCenter.containsWin(HeroSoulTransferMainWindow.NAME))
         {
            PopUpCenter.removePopUp(HeroSoulTransferMainWindow.NAME);
         }
         this.setViewComponent(new HeroSoulTransferMainWindow());
         PopUpCenter.addPopUp(HeroSoulTransferMainWindow.NAME,this.ui,true);
         var _loc1_:SoulTransferProxy = AppFacade.instance.retrieveProxy(SoulTransferProxy.NAME) as SoulTransferProxy;
         this.ui.linerTransfer.refresh(_loc1_.linerConfigHead);
         this.ui.tabBar.addEventListener(TabEvent.Tab_IndexChange,this.onTabBarChange);
      }
      
      protected function onTabBarChange(param1:Event) : void
      {
         param1.stopImmediatePropagation();
         var _loc2_:SoulTransferProxy = AppFacade.instance.retrieveProxy(SoulTransferProxy.NAME) as SoulTransferProxy;
         if(this.ui.tabBar.selectedIndex == 0)
         {
            this.ui.linerTransfer.refresh(_loc2_.linerConfigHead);
         }
         else if(this.ui.tabBar.selectedIndex == 1)
         {
            this.ui.freeTransfer.refresh(_loc2_.freeConfg);
         }
         else
         {
            this.ui.freeTransfreOfTwo.refresh(_loc2_.freeConfgOfTwo);
         }
      }
      
      public function get ui() : HeroSoulTransferMainWindow
      {
         return this.getViewComponent() as HeroSoulTransferMainWindow;
      }
   }
}

