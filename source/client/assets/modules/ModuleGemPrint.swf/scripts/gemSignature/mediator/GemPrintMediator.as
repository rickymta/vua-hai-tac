package gemSignature.mediator
{
   import flash.events.DataEvent;
   import flash.events.Event;
   import flash.geom.Point;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.data.group.HeroDetailData;
   import game.items.framework.interfaces.IBasicInterface;
   import game.items.framework.interfaces.IGemInterface;
   import game.items.framework.items.Gem;
   import game.items.framework.items.Item;
   import game.items.framework.templates.Template_Gem;
   import game.mvc.NoticeConst;
   import gemSignature.command.GemPrintCommand;
   import gemSignature.event.SelectWeaponEvent;
   import gemSignature.manager.GemPrintManager;
   import gemSignature.proxy.GemPrintProxy;
   import gemSignature.view.GemPrintWindow;
   import mmo.ext.font.TextFormatLib;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   
   public class GemPrintMediator extends PirateMediator
   {
      
      public static const NAME:String = "gemSignature.mediator.SignatureMediator";
      
      private var _signatureWin:GemPrintWindow;
      
      public var selectHero:int;
      
      private var _selectedEquip:Item;
      
      public function GemPrintMediator(param1:Object = null)
      {
         super(NAME,param1);
         this._signatureWin = param1 as GemPrintWindow;
         this._signatureWin.showHander = this.showHandler;
         this._signatureWin.heroList.addEventListener(GemPrintManager.SELECT_HERO,this.selectHero_Handler);
         this._signatureWin.gemListPanel.addEventListener(SelectWeaponEvent.SELECT_WEAPON,this.selectWeapon_Handler);
         this._signatureWin.gemListPanel.addEventListener(GemPrintManager.OPEN_BAG_DATA,this.showBagData);
         this._signatureWin.signatureInfoPanel.addEventListener(GemPrintManager.START_PRINT,this.startPrintHandler);
      }
      
      private function showHandler(param1:Object) : void
      {
         checkDataAvialable(this.onComplete);
      }
      
      private function onComplete() : void
      {
         var _loc1_:GemPrintProxy = facade.retrieveProxy(GemPrintProxy.NAME) as GemPrintProxy;
         this._signatureWin.heroList.setHerosInfo(_loc1_.getHeroList());
         this._signatureWin.heroList.clickRoleHero();
         sendNotification(NoticeConst.CS_GET_GEM_PRINTINFO);
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().bagData,MainData.getInstance().groupData];
      }
      
      private function selectHero_Handler(param1:DataEvent) : void
      {
         this.selectHero = int(param1.data);
         this._signatureWin.gemListPanel.slectHero = this.selectHero;
         this._selectedEquip = null;
         this._signatureWin.signatureInfoPanel.resetData();
         var _loc2_:HeroDetailData = MainData.getInstance().groupData.getHeroDataByHeroID(this.selectHero);
         this._signatureWin.gemListPanel.setHeroData(_loc2_,this._signatureWin.tab.selectedIndex);
      }
      
      private function selectWeapon_Handler(param1:SelectWeaponEvent) : void
      {
         var _loc2_:Gem = param1.item as Gem;
         if(!_loc2_)
         {
            return;
         }
         this._selectedEquip = _loc2_;
         this._signatureWin.signatureInfoPanel.setPrintData(_loc2_);
      }
      
      private function showBagData(param1:Event) : void
      {
         var conditionFun:Function = null;
         var event:Event = param1;
         conditionFun = function(param1:Item):Boolean
         {
            var _loc2_:IBasicInterface = param1.template;
            return _loc2_ is IGemInterface && Template_Gem(_loc2_).imprintLevel != "";
         };
         this.selectHero = 0;
         this._selectedEquip = null;
         this._signatureWin.heroList.clearSelectHero();
         this._signatureWin.signatureInfoPanel.resetData();
         this._signatureWin.gemListPanel.setBagData(MainData.getInstance().bagData.userBag.getItemsByCondition(conditionFun));
      }
      
      private function startPrintHandler(param1:Event) : void
      {
         if(!this._selectedEquip)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("gemSignature.13"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         var _loc2_:Template_Gem = this._selectedEquip.template as Template_Gem;
         var _loc3_:int = GemPrintManager.getCurPrintMaxLv(_loc2_);
         var _loc4_:Gem = this._selectedEquip as Gem;
         if(_loc4_.printLv >= _loc3_)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("gemSignature.7"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         var _loc5_:GemPrintProxy = facade.retrieveProxy(GemPrintProxy.NAME) as GemPrintProxy;
         var _loc6_:int = GemPrintManager.getPrintCost(_loc4_);
         if(_loc5_.signStone < _loc6_)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("gemSignature.8"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         sendNotification(NoticeConst.CS_GEM_PRINT,_loc4_.item_id);
      }
      
      override public function onRegister() : void
      {
         if(!facade.hasProxy(GemPrintProxy.NAME))
         {
            facade.registerProxy(new GemPrintProxy());
         }
         facade.registerCommand(NoticeConst.CS_GET_GEM_PRINTINFO,GemPrintCommand);
         facade.registerCommand(NoticeConst.CS_GEM_PRINT,GemPrintCommand);
         facade.registerCommand(NoticeConst.CS_GEM_SMITH,GemPrintCommand);
      }
      
      override public function onRemove() : void
      {
         facade.removeCommand(NoticeConst.CS_GET_GEM_PRINTINFO);
         facade.removeCommand(NoticeConst.CS_GEM_PRINT);
         facade.removeCommand(NoticeConst.CS_GEM_SMITH);
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc4_:Number = NaN;
         var _loc5_:Point = null;
         var _loc2_:GemPrintProxy = facade.retrieveProxy(GemPrintProxy.NAME) as GemPrintProxy;
         var _loc3_:Object = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.SC_GET_GEM_PRINTINFO:
               this._signatureWin.signatureInfoPanel.updateSignNum(_loc2_.signStone);
               break;
            case NoticeConst.SC_GEM_PRINT:
               this._signatureWin.gemListPanel.freshEquipInfo(Gem(this._selectedEquip));
               this._signatureWin.signatureInfoPanel.setPrintData(Gem(this._selectedEquip));
               this._signatureWin.signatureInfoPanel.updateSignNum(_loc2_.signStone);
               if(this.selectHero != 0)
               {
                  sendNotification(NoticeConst.SC_ENCHASE);
                  sendNotification(NoticeConst.SC_STRENGTH_REFRESH_POWER,this.selectHero);
               }
               break;
            case GemPrintManager.PRINT_COMPLETE_TIPS:
               _loc4_ = this._signatureWin.width / 2 - 113;
               _loc5_ = this._signatureWin.localToGlobal(new Point(_loc4_,100));
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":String(_loc3_),
                  "textFormat":TextFormatLib.format_0x00FF00_14px,
                  "point":_loc5_
               });
               break;
            case NoticeConst.SC_GEM_SMITH:
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_GET_GEM_PRINTINFO,NoticeConst.SC_GEM_PRINT,NoticeConst.SC_GEM_SMITH,GemPrintManager.PRINT_COMPLETE_TIPS];
      }
   }
}

