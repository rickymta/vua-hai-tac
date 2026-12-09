package blacksmith.mediator
{
   import blacksmith.command.TreasureSmithCommand;
   import blacksmith.events.treasure.TreasureReplaceEvent;
   import blacksmith.events.treasure.TreasureSmithEvent;
   import blacksmith.manage.TreasureSmithManager;
   import blacksmith.proxy.BlacksmithProxy;
   import blacksmith.proxy.TreasureSmithProxy;
   import blacksmith.ui.HeroListPanel;
   import blacksmith.ui.TreasureBlackSmithWindow;
   import flash.events.DataEvent;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.data.group.HeroData;
   import game.items.ItemManager;
   import game.items.framework.items.TreasureItem;
   import game.items.framework.templates.Template_Treasure;
   import game.modules.chat.msgInfo.MessageReceive;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   
   public class TreasureBlackSmithMediator extends PirateMediator
   {
      
      public static const NAME:String = "TreasureBlackSmithMediator";
      
      private var _treasureSmithWin:TreasureBlackSmithWindow;
      
      private var _selectHeroId:int;
      
      public function TreasureBlackSmithMediator(param1:Object = null)
      {
         super(NAME,param1);
         this._treasureSmithWin = param1 as TreasureBlackSmithWindow;
         this._treasureSmithWin.showHander = this.showHandler;
         this._treasureSmithWin.heroList.addEventListener(HeroListPanel.SELECTHERO,this.selectHeroHandler);
         this._treasureSmithWin.treasureRefreshPanel.addEventListener(TreasureSmithEvent.TREASURE_SMITH,this.onTreasureSmithEvent);
         this._treasureSmithWin.treasureRefreshPanel.addEventListener(TreasureReplaceEvent.TREASURE_SMITH_REPLACE,this.onTreasureSmithReplace);
      }
      
      private function showHandler(param1:Object) : void
      {
         checkDataAvialable(this.onComplete);
      }
      
      private function onComplete() : void
      {
         var _loc1_:BlacksmithProxy = facade.retrieveProxy(BlacksmithProxy.NAME) as BlacksmithProxy;
         this._treasureSmithWin.heroList.setHerosInfo(_loc1_.getHeroList());
         this._treasureSmithWin.unuseEquipment.setInfo(_loc1_.getTreasureFromUserBag());
         this._treasureSmithWin.heroList.clickRoleHero();
         this._treasureSmithWin.treasureEquipmentList.clickDefaultTreasure();
         sendNotification(NoticeConst.CS_TREASURE_SMITH_INFO);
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
         this._treasureSmithWin.treasureEquipmentList.setTreasureEquipmentsInfo(_loc3_);
         this._selectHeroId = int(param1.data);
         this._treasureSmithWin.treasureRefreshPanel.clearRefreshData();
         this._treasureSmithWin.unuseEquipment.clearSelect();
      }
      
      private function onTreasureSmithEvent(param1:TreasureSmithEvent) : void
      {
         var _loc9_:int = 0;
         var _loc10_:int = 0;
         var _loc13_:Number = 0;
         var _loc14_:int = 0;
         var _loc15_:Array = null;
         var _loc16_:String = null;
         var _loc17_:int = 0;
         var _loc18_:Object = null;
         var _loc19_:String = null;
         var _loc2_:int = param1.itemId;
         var _loc3_:TreasureItem = ItemManager.getInstance().getItemInstanceByID(_loc2_) as TreasureItem;
         var _loc4_:Template_Treasure = _loc3_.template as Template_Treasure;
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
         var _loc11_:Number = Number(MainData.getInstance().userData.belly_num);
         var _loc12_:TreasureSmithProxy = facade.retrieveProxy(TreasureSmithProxy.NAME) as TreasureSmithProxy;
         if(_loc6_ == 0)
         {
            _loc7_ = int(TreasureSmithManager.getSmithCostByGold(_loc3_,_loc5_,0)[0]);
            _loc8_ = int(TreasureSmithManager.getSmithCostByGold(_loc3_,_loc5_,0)[1]);
            _loc13_ = Number(MainData.getInstance().userData.gold_num);
            if(_loc7_ > _loc13_)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("treasureSmith.17"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               return;
            }
            if(_loc8_ > _loc11_)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("treasureSmith.18"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               return;
            }
         }
         else if(_loc6_ == 1)
         {
            _loc7_ = int(TreasureSmithManager.getSmithCostByGold(_loc3_,_loc5_,1)[0]);
            _loc8_ = int(TreasureSmithManager.getSmithCostByGold(_loc3_,_loc5_,1)[1]);
            _loc14_ = _loc12_.energyNum;
            if(_loc7_ > _loc14_)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("treasureSmith.19"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               return;
            }
            if(_loc8_ > _loc11_)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("treasureSmith.18"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               return;
            }
         }
         else if(_loc6_ == 2)
         {
            _loc15_ = TreasureSmithManager.getSmithCostByItem(_loc3_,_loc5_);
            _loc16_ = "";
            _loc17_ = 0;
            for each(_loc18_ in _loc15_)
            {
               _loc10_ = int(MainData.getInstance().bagData.userBag.numItems(_loc18_.itemId));
               _loc9_ = int(_loc18_.num);
               if(_loc10_ < _loc9_)
               {
                  _loc19_ = MessageReceive.getItemColorName(_loc18_.itemId);
                  _loc16_ += StringUtil.substitute(Globalization.getString("treasureSmith.42"),_loc19_);
                  _loc17_ += _loc9_ - _loc10_;
               }
            }
            if(_loc17_ > 0)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":_loc16_,
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               return;
            }
         }
         sendNotification(NoticeConst.CS_TREASURE_SMITH,{
            "itemId":_loc2_,
            "smithType":_loc6_,
            "layer":_loc5_
         });
      }
      
      private function onTreasureSmithReplace(param1:TreasureReplaceEvent) : void
      {
         var _loc2_:int = param1.itemId;
         var _loc3_:TreasureItem = ItemManager.getInstance().getItemInstanceByID(_loc2_) as TreasureItem;
         var _loc4_:int = int(_loc3_.needRepalceNum);
         if(_loc4_ <= 0)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("treasureSmith.21"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         sendNotification(NoticeConst.CS_TREASURE_SMITH_REPLACE,{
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
         facade.registerProxy(new TreasureSmithProxy());
         facade.registerCommand(NoticeConst.CS_TREASURE_SMITH_INFO,TreasureSmithCommand);
         facade.registerCommand(NoticeConst.CS_TREASURE_SMITH,TreasureSmithCommand);
         facade.registerCommand(NoticeConst.CS_TREASURE_SMITH_REPLACE,TreasureSmithCommand);
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy(TreasureSmithProxy.NAME);
         facade.removeCommand(NoticeConst.CS_TREASURE_SMITH_INFO);
         facade.removeCommand(NoticeConst.CS_TREASURE_SMITH);
         facade.removeCommand(NoticeConst.CS_TREASURE_SMITH_REPLACE);
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:TreasureSmithProxy = facade.retrieveProxy(TreasureSmithProxy.NAME) as TreasureSmithProxy;
         switch(param1.getName())
         {
            case NoticeConst.SC_TREASURE_SMITH:
               this._treasureSmithWin.treasureRefreshPanel.updateRefreshData(param1.getBody() as Array);
               this._treasureSmithWin.treasureRefreshPanel.updateEnergyNum(_loc2_.energyNum);
               break;
            case NoticeConst.SC_TREASURE_SMITH_REPLACE:
               this._treasureSmithWin.treasureRefreshPanel.updateReplaceData(param1.getBody() as Array);
               if(this._selectHeroId != 0 && this._treasureSmithWin.isHeroTreasure)
               {
                  sendNotification(NoticeConst.SC_STRENGTH_REFRESH_POWER,this._selectHeroId);
               }
               break;
            case NoticeConst.SC_TREASURE_SMITH_INFO:
               this._treasureSmithWin.treasureRefreshPanel.updateEnergyNum(_loc2_.energyNum);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_TREASURE_SMITH_INFO,NoticeConst.SC_TREASURE_SMITH,NoticeConst.SC_TREASURE_SMITH_REPLACE];
      }
   }
}

