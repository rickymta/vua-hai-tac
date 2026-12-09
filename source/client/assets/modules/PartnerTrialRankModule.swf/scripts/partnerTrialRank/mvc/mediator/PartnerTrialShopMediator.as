package partnerTrialRank.mvc.mediator
{
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.events.PageNavigatorEvent;
   import game.items.ItemManager;
   import game.items.ItemQualityInfo;
   import game.items.framework.interfaces.IBasicInterface;
   import game.modules.chat.msgInfo.MessageReceive;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import partnerTrialRank.mvc.proxy.DataProxy;
   import partnerTrialRank.mvc.proxy.data.TrialShopVO;
   import partnerTrialRank.mvc.view.PartnerTrialShopView;
   import partnerTrialRank.mvc.view.shop.ShopItem;
   import util.Globalization;
   
   public class PartnerTrialShopMediator extends PirateMediator
   {
      
      public static const NAME:String = "partnerTrialRank.mvc.mediator.PartnerTrialShopMediator";
      
      private var view:PartnerTrialShopView;
      
      private var dataProxy:DataProxy;
      
      private var _dataList:Vector.<TrialShopVO>;
      
      public function PartnerTrialShopMediator(param1:Object = null)
      {
         super(NAME,param1);
         this.view = param1 as PartnerTrialShopView;
         this.dataProxy = facade.retrieveProxy(DataProxy.NAME) as DataProxy;
         this.view.showHander = this.showHandler;
         this.view.closeHander = this.closeHandler;
         this.view.pageBtn.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.changePageHandler);
      }
      
      override public function onRegister() : void
      {
      }
      
      override public function onRemove() : void
      {
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().bagData];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Object = param1.getBody();
         var _loc3_:* = param1.getName();
         switch(0)
         {
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [];
      }
      
      private function showHandler(param1:Object) : void
      {
         checkDataAvialable(this.checkOver);
      }
      
      private function checkOver() : void
      {
      }
      
      private function closeHandler() : void
      {
      }
      
      private function changePageHandler(param1:PageNavigatorEvent) : void
      {
         this.freshPageData();
      }
      
      private function updatePartnerTrialShopInfo() : void
      {
         var _loc1_:Vector.<TrialShopVO> = this.dataProxy.getShopItemList();
         if(_loc1_.length <= 0)
         {
            return;
         }
         this._dataList = _loc1_;
         var _loc2_:int = 1;
         var _loc3_:int = Math.ceil(_loc1_.length / this.view.NUM_PER_PAGE);
         this.view.pageBtn.init(_loc2_,_loc3_);
         this.freshPageData();
      }
      
      private function freshPageData() : void
      {
         var _loc4_:uint = 0;
         var _loc5_:TrialShopVO = null;
         var _loc6_:ShopItem = null;
         var _loc1_:uint = this.dataProxy.shopValue;
         this.view.myValue.text;
         var _loc2_:int = int(this.view.pageBtn.currentPage);
         var _loc3_:uint = 0;
         while(_loc3_ < this.view.NUM_PER_PAGE)
         {
            _loc4_ = (_loc2_ - 1) * this.view.NUM_PER_PAGE + _loc3_;
            _loc5_ = _loc4_ < this._dataList.length ? this._dataList[_loc4_] : null;
            _loc6_ = this.view.mcList[_loc3_];
            _loc6_.clearData();
            _loc6_.visible = false;
            if(_loc5_)
            {
               _loc6_.visible = true;
               _loc6_.setData(_loc5_,_loc1_,this.exchangeHandler,this.view.exchangeWin);
            }
            _loc3_++;
         }
      }
      
      private function exchangeHandler(param1:TrialShopVO, param2:int) : void
      {
         var userBagGridNum:int;
         var temp:IBasicInterface;
         var itemName:String;
         var color:uint;
         var itemColor:String;
         var exchangeId:int = 0;
         var popText:String = null;
         var data:TrialShopVO = param1;
         var exchangeNum:int = param2;
         exchangeId = data.id;
         var exchangeTipsStr:String = Globalization.getString("peakedness.59");
         var exchangeTimes:int = 0;
         var tempId:int = data.itemTempId;
         var unitScore:int = data.consumeScore;
         var needLevel:int = data.needLevel;
         var userLevel:int = int(MainData.getInstance().groupData.roleModle.level);
         var userScore:int = int(this.dataProxy.shopValue);
         if(data.limitTime > 0)
         {
            if(exchangeTimes >= data.limitTime)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("AttackTeamGroupUpMoudle.2"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               return;
            }
         }
         if(userScore < unitScore * exchangeNum)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":exchangeTipsStr,
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         if(userLevel < needLevel)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("AttackTeamGroupUpMoudle.3"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         userBagGridNum = int(MainData.getInstance().bagData.userBag.getLastGridsNum());
         if(userBagGridNum == 0)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("AttackTeamGroupUpMoudle.5"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         temp = ItemManager.getInstance().getItemTemplate(tempId.toString());
         itemName = temp.name;
         color = uint(ItemQualityInfo.getQualityColor(temp.quality));
         itemColor = MessageReceive.parseColor(color);
         if(data.limitTime > 0)
         {
            popText = StringUtil.substitute(StringUtil.substitute(Globalization.getString("AttackTeamGroupUpMoudle.6"),itemName,itemColor),data.limitTime - exchangeTimes,data.getNum * exchangeNum);
         }
         else
         {
            popText = StringUtil.substitute(Globalization.getString("AttackTeamGroupUpMoudle.7"),itemName,itemColor,data.getNum * exchangeNum);
         }
         PopUpCenter.confirmWin2(popText,function():void
         {
            sendNotification(NoticeConst.CS_PEAKEDNESS_SHOP_BUYITEM,{
               "id":exchangeId,
               "num":exchangeNum
            });
         },null,Globalization.getString("Globalization.37"),Globalization.getString("Globalization.38"),true);
      }
   }
}

