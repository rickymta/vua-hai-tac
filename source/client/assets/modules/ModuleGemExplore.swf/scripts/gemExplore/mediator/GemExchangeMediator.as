package gemExplore.mediator
{
   import flash.events.Event;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.items.ItemManager;
   import game.items.ItemQualityInfo;
   import game.items.framework.items.Gem;
   import game.items.framework.items.Item;
   import game.items.framework.items.ItemFactory;
   import game.modules.chat.msgInfo.MessageReceive;
   import game.mvc.NoticeConst;
   import gemExplore.command.GemExploreCommand;
   import gemExplore.event.GemExploreEvent;
   import gemExplore.proxy.GemExploreProxy;
   import gemExplore.util.ExploreUtil;
   import gemExplore.view.GemExchangeWindow;
   import gemExplore.view.ui.EightGemExchangeUI;
   import gemExplore.view.ui.SevenGemExchangeUI;
   import gemExplore.view.ui.component.ExchangeSlot;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   
   public class GemExchangeMediator extends PirateMediator
   {
      
      public static const NAME:String = "GemExchangeMediator";
      
      private var _gemExchangeWindow:GemExchangeWindow;
      
      private var _srcItemId:Array;
      
      private var _targetTempId:String;
      
      private var _bagInfo:Object;
      
      public function GemExchangeMediator(param1:Object = null)
      {
         super(NAME,param1);
         this._gemExchangeWindow = param1 as GemExchangeWindow;
         this._gemExchangeWindow.showHander = this.showHandler;
      }
      
      private function showHandler(param1:Object) : void
      {
         this._gemExchangeWindow.setDefaultTab();
         this._gemExchangeWindow.sixGemExchangeUI.addEventListener(GemExploreEvent.GEM_EXCHANGE,this.onGemExchange);
         this._gemExchangeWindow.sevenGemExchangeUI.addEventListener(GemExploreEvent.GEM_EXCHANGE,this.onGemExchange);
         this._gemExchangeWindow.eightGemExchangeUI.addEventListener(GemExploreEvent.GEM_EXCHANGE,this.onGemExchange);
         this._gemExchangeWindow.addEventListener(GemExchangeWindow.EXCHANGE_GEM_COMPLETE,this.onGemExchangeComplete);
         sendNotification(NoticeConst.CS_GEM_INTEGRAL_POINT);
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().bagData];
      }
      
      private function onGemExchange(param1:GemExploreEvent) : void
      {
         var tipsTxt:String;
         var targetGem:ExchangeSlot = null;
         var srcLevel:int = 0;
         var srcName:String = null;
         var srcTotalExp:Number = NaN;
         var srcId:int = 0;
         var targetLevel:int = 0;
         var targetName:String = null;
         var srcGem:Gem = null;
         var event:GemExploreEvent = param1;
         var proxy:GemExploreProxy = facade.retrieveProxy(GemExploreProxy.NAME) as GemExploreProxy;
         targetGem = event.itemId[0];
         if(proxy.gemIntegral < targetGem.needPoint)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("explore.81"),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
            return;
         }
         if(proxy.gemCream < targetGem.needGemCream)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("explore.127"),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
            return;
         }
         this._srcItemId = event.pos;
         this._targetTempId = String(targetGem.tempId);
         if(targetGem.num > this._srcItemId.length)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("explore.37"),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
            return;
         }
         tipsTxt = Globalization.getString("explore.38");
         if(this._gemExchangeWindow.exchangeTab.selectedIndex == 1)
         {
            for each(srcId in this._srcItemId)
            {
               srcGem = ItemManager.getInstance().getItemInstanceByID(srcId) as Gem;
               srcLevel = int(srcGem.level);
               srcName = MessageReceive.getItemColorName(srcGem.template.id);
               srcTotalExp = Number(srcGem.exp);
            }
            targetLevel = ExploreUtil.getLevelByExp(srcTotalExp,this._targetTempId);
            targetName = MessageReceive.getItemColorName(int(this._targetTempId));
            tipsTxt += StringUtil.substitute(Globalization.getString("explore.113"),srcLevel,srcName,targetLevel,targetName);
         }
         PopUpCenter.confirmWin(tipsTxt,function():void
         {
            sendNotification(NoticeConst.CS_GEM_EXCHANGE,{
               "srcItemIds":_srcItemId,
               "targetTempId":_targetTempId,
               "needPoint":targetGem.needPoint,
               "needCream":targetGem.needGemCream
            });
         },null,0,true);
      }
      
      private function onGemExchangeComplete(param1:Event) : void
      {
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:String = null;
         var _loc7_:String = null;
         var _loc8_:* = undefined;
         var _loc9_:String = null;
         var _loc10_:int = 0;
         var _loc11_:String = null;
         var _loc12_:Item = null;
         var _loc2_:uint = uint(ItemQualityInfo.getQualityColor(6));
         var _loc3_:Array = [];
         for each(_loc4_ in this._srcItemId)
         {
            _loc9_ = ItemManager.getInstance().getItemInstanceByID(_loc4_).name;
            _loc9_ = "<font color=\'" + MessageReceive.parseColor(_loc2_) + "\'>" + _loc9_ + "</font>";
            _loc10_ = int(ItemManager.getInstance().getItemInstanceByID(_loc4_).quality);
            _loc11_ = StringUtil.substitute(Globalization.getString("explore.43"),_loc10_,_loc9_);
            _loc3_.push(_loc11_);
         }
         _loc5_ = int(ItemManager.getInstance().getItemTemplate(this._targetTempId).quality);
         _loc6_ = ItemManager.getInstance().getItemTemplate(this._targetTempId).name;
         _loc6_ = "<font color=\'" + MessageReceive.parseColor(_loc2_) + "\'>" + _loc6_ + "</font>";
         _loc7_ = "";
         switch(_loc3_.length)
         {
            case 1:
               _loc7_ = StringUtil.substitute(Globalization.getString("explore.40"),_loc3_[0],_loc5_,_loc6_);
               break;
            case 2:
               _loc7_ = StringUtil.substitute(Globalization.getString("explore.41"),_loc3_[0],_loc3_[1],_loc5_,_loc6_);
               break;
            case 3:
               _loc7_ = StringUtil.substitute(Globalization.getString("explore.42"),_loc3_[0],_loc3_[1],_loc3_[2],_loc5_,_loc6_);
         }
         sendNotification(NoticeConst.POP_TEXT_TIPS,{
            "text":_loc7_,
            "textFormat":TextFormatLib.format_0x00FF00_14px
         });
         for(_loc8_ in this._bagInfo)
         {
            _loc12_ = ItemFactory.creatItem(this._bagInfo[_loc8_]);
            MainData.getInstance().bagData.setGridItem(_loc8_,_loc12_);
         }
      }
      
      override public function onRegister() : void
      {
         facade.registerCommand(NoticeConst.CS_GEM_EXCHANGE,GemExploreCommand);
         facade.registerCommand(NoticeConst.CS_GEM_INTEGRAL_POINT,GemExploreCommand);
         facade.registerCommand(NoticeConst.CS_GEM_EXCHANGEALL,GemExploreCommand);
      }
      
      override public function onRemove() : void
      {
         facade.removeCommand(NoticeConst.CS_GEM_EXCHANGE);
         facade.removeCommand(NoticeConst.CS_GEM_INTEGRAL_POINT);
         facade.removeCommand(NoticeConst.CS_GEM_EXCHANGEALL);
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Object = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.SET_EXCHANGE_GEM:
               this._gemExchangeWindow.curExchangeUI.setGemByDBClick(param1.getBody() as Item);
               break;
            case NoticeConst.SC_EXCHANGE_GEM:
               this._gemExchangeWindow.playEffect();
               if(this._gemExchangeWindow.curExchangeUI is SevenGemExchangeUI)
               {
                  SevenGemExchangeUI(this._gemExchangeWindow.curExchangeUI).updateExchangePoint(_loc2_.gemIntegral);
               }
               else if(this._gemExchangeWindow.curExchangeUI is EightGemExchangeUI)
               {
                  EightGemExchangeUI(this._gemExchangeWindow.curExchangeUI).updateExchangePoint(_loc2_.gemIntegral,_loc2_.gemCream);
               }
               break;
            case NoticeConst.SC_GEM_INTEGRAL_POINT:
               this._gemExchangeWindow.sevenGemExchangeUI.updateExchangePoint(_loc2_.gemIntegral);
               this._gemExchangeWindow.eightGemExchangeUI.updateExchangePoint(_loc2_.gemIntegral,_loc2_.gemCream);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SET_EXCHANGE_GEM,NoticeConst.SC_EXCHANGE_GEM,NoticeConst.SC_GEM_INTEGRAL_POINT];
      }
   }
}

