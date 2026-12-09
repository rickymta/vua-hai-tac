package blacksmith.mediator
{
   import blacksmith.command.GemSmithCommand;
   import blacksmith.events.treasure.TreasureReplaceEvent;
   import blacksmith.events.treasure.TreasureSmithEvent;
   import blacksmith.manage.TreasureSmithManager;
   import blacksmith.proxy.BlacksmithProxy;
   import blacksmith.proxy.GemSmithProxy;
   import blacksmith.ui.GemSmithWindow;
   import blacksmith.ui.HeroListPanel;
   import flash.events.DataEvent;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.data.group.HeroData;
   import game.items.ItemManager;
   import game.items.framework.items.Gem;
   import game.items.framework.templates.Template_Gem;
   import game.modules.chat.msgInfo.MessageReceive;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   
   public class GemSmithMediator extends PirateMediator
   {
      
      public static const NAME:String = "blacksmith.mediator.GemSmithMediator";
      
      private var _gemSmithWin:GemSmithWindow;
      
      private var _selectHeroId:int;
      
      public function GemSmithMediator(param1:Object = null)
      {
         super(NAME,param1);
         this._gemSmithWin = param1 as GemSmithWindow;
         this._gemSmithWin.showHander = this.showHandler;
         this._gemSmithWin.heroList.addEventListener(HeroListPanel.SELECTHERO,this.selectHeroHandler);
         this._gemSmithWin.gemRefreshPanel.addEventListener(TreasureSmithEvent.TREASURE_SMITH,this.onGemSmithEvent);
         this._gemSmithWin.gemRefreshPanel.addEventListener(TreasureReplaceEvent.TREASURE_SMITH_REPLACE,this.onGemSmithReplace);
      }
      
      private function showHandler(param1:Object) : void
      {
         checkDataAvialable(this.onComplete);
      }
      
      private function onComplete() : void
      {
         var _loc1_:BlacksmithProxy = facade.retrieveProxy(BlacksmithProxy.NAME) as BlacksmithProxy;
         this._gemSmithWin.heroList.setHerosInfo(_loc1_.getHeroList());
         this._gemSmithWin.unuseEquipment.setInfo(_loc1_.getEightGemFromUserBag());
         this._gemSmithWin.heroList.clickRoleHero();
         this._gemSmithWin.gemEquipmentList.clickDefaultGem();
         sendNotification(NoticeConst.CS_GEM_INTEGRAL_POINT);
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().bagData,MainData.getInstance().groupData];
      }
      
      private function selectHeroHandler(param1:DataEvent) : void
      {
         param1.stopImmediatePropagation();
         var _loc2_:BlacksmithProxy = facade.retrieveProxy(BlacksmithProxy.NAME) as BlacksmithProxy;
         var _loc3_:HeroData = _loc2_.getHeroInfoByHeroID(int(param1.data));
         this._gemSmithWin.gemEquipmentList.setGemEquipmentsInfo(_loc3_);
         this._selectHeroId = int(param1.data);
         this._gemSmithWin.gemRefreshPanel.clearRefreshData();
         this._gemSmithWin.unuseEquipment.clearSelect();
      }
      
      private function onGemSmithEvent(param1:TreasureSmithEvent) : void
      {
         var _loc9_:int = 0;
         var _loc10_:int = 0;
         var _loc12_:Number = 0;
         var _loc13_:int = 0;
         var _loc14_:Array = null;
         var _loc15_:String = null;
         var _loc16_:int = 0;
         var _loc17_:Object = null;
         var _loc18_:String = null;
         var _loc2_:int = param1.itemId;
         var _loc3_:Gem = ItemManager.getInstance().getItemInstanceByID(_loc2_) as Gem;
         var _loc4_:Template_Gem = _loc3_.template as Template_Gem;
         if(_loc3_ == null)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("treasureSmith.14"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         if(_loc3_.openSealNum <= 0)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("treasureSmith.15"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         var _loc5_:Array = param1.layers;
         if(_loc5_ == null || _loc5_.length == 0)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("treasureSmith.16"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         var _loc6_:int = param1.smithType;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc11_:GemSmithProxy = facade.retrieveProxy(GemSmithProxy.NAME) as GemSmithProxy;
         if(_loc6_ == 0)
         {
            _loc7_ = int(TreasureSmithManager.getGemSmithCost(_loc3_,_loc5_,0)[0]);
            _loc8_ = int(TreasureSmithManager.getGemSmithCost(_loc3_,_loc5_,0)[1]);
            _loc12_ = Number(MainData.getInstance().userData.gold_num);
            if(_loc7_ > _loc12_)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("treasureSmith.17"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               return;
            }
            if(_loc8_ > _loc11_.gemIntegralNum)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("gemSmith.4"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               return;
            }
         }
         else if(_loc6_ == 1)
         {
            _loc7_ = int(TreasureSmithManager.getGemSmithCost(_loc3_,_loc5_,1)[0]);
            _loc8_ = int(TreasureSmithManager.getGemSmithCost(_loc3_,_loc5_,1)[1]);
            _loc13_ = _loc11_.gemCreamNum;
            if(_loc7_ > _loc13_)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("gemSmith.5"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               return;
            }
            if(_loc8_ > _loc11_.gemIntegralNum)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("gemSmith.4"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               return;
            }
         }
         else if(_loc6_ == 2)
         {
            _loc14_ = TreasureSmithManager.getGemSmithCostByItem(_loc3_,_loc5_);
            _loc15_ = "";
            _loc16_ = 0;
            for each(_loc17_ in _loc14_)
            {
               _loc10_ = int(MainData.getInstance().bagData.userBag.numItems(_loc17_.itemId));
               _loc9_ = int(_loc17_.num);
               if(_loc10_ < _loc9_)
               {
                  _loc18_ = MessageReceive.getItemColorName(_loc17_.itemId);
                  _loc15_ += StringUtil.substitute(Globalization.getString("treasureSmith.42"),_loc18_);
                  _loc16_ += _loc9_ - _loc10_;
               }
            }
            if(_loc16_ > 0)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":_loc15_,
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               return;
            }
         }
         sendNotification(NoticeConst.CS_EIGHT_GEM_SMITH,{
            "itemId":_loc2_,
            "smithType":_loc6_,
            "layer":_loc5_
         });
      }
      
      private function onGemSmithReplace(param1:TreasureReplaceEvent) : void
      {
         var _loc2_:int = param1.itemId;
         var _loc3_:Gem = ItemManager.getInstance().getItemInstanceByID(_loc2_) as Gem;
         var _loc4_:int = int(_loc3_.needRepalceNum);
         if(_loc4_ <= 0)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("treasureSmith.21"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         sendNotification(NoticeConst.CS_GEM_SMITH_REPLACE,{
            "itemId":_loc2_,
            "layer":param1.replaceLayer
         });
      }
      
      override public function onRegister() : void
      {
         if(!facade.retrieveProxy(BlacksmithProxy.NAME))
         {
            facade.registerProxy(new BlacksmithProxy());
         }
         facade.registerProxy(new GemSmithProxy());
         facade.registerCommand(NoticeConst.CS_GEM_INTEGRAL_POINT,GemSmithCommand);
         facade.registerCommand(NoticeConst.CS_EIGHT_GEM_SMITH,GemSmithCommand);
         facade.registerCommand(NoticeConst.CS_GEM_SMITH_REPLACE,GemSmithCommand);
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy(GemSmithProxy.NAME);
         facade.removeCommand(NoticeConst.CS_GEM_INTEGRAL_POINT);
         facade.removeCommand(NoticeConst.CS_EIGHT_GEM_SMITH);
         facade.removeCommand(NoticeConst.CS_GEM_SMITH_REPLACE);
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:GemSmithProxy = facade.retrieveProxy(GemSmithProxy.NAME) as GemSmithProxy;
         switch(param1.getName())
         {
            case NoticeConst.SC_EIGHT_GEM_SMITH:
               this._gemSmithWin.gemRefreshPanel.updateRefreshData(param1.getBody() as Array);
               this._gemSmithWin.gemRefreshPanel.updateNum(_loc2_.gemIntegralNum,_loc2_.gemCreamNum);
               break;
            case NoticeConst.SC_GEM_SMITH_REPLACE:
               this._gemSmithWin.gemRefreshPanel.updateReplaceData(param1.getBody() as Array);
               if(this._selectHeroId != 0 && this._gemSmithWin.isHeroGem)
               {
                  sendNotification(NoticeConst.SC_STRENGTH_REFRESH_POWER,this._selectHeroId);
               }
               break;
            case NoticeConst.SC_GEM_INTEGRAL_POINT:
               this._gemSmithWin.gemRefreshPanel.updateNum(_loc2_.gemIntegralNum,_loc2_.gemCreamNum);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_GEM_INTEGRAL_POINT,NoticeConst.SC_EIGHT_GEM_SMITH,NoticeConst.SC_GEM_SMITH_REPLACE];
      }
   }
}

