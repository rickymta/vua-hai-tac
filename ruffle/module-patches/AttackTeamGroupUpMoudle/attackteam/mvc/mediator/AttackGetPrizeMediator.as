package attackteam.mvc.mediator
{
   import attackteam.mvc.command.AttackGetPrizeCommand;
   import attackteam.mvc.proxy.AttackGetPrizeProxy;
   import attackteam.mvc.view.AttackGetPrizeWin;
   import attackteam.mvc.view.PrizeExchangeWin;
   import flash.events.DataEvent;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.data.group.HeroDetailData;
   import game.events.BaseEvent;
   import game.items.ItemManager;
   import game.items.ItemQualityInfo;
   import game.items.framework.interfaces.IBasicInterface;
   import game.manager.XmlManager;
   import game.modules.chat.msgInfo.MessageReceive;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   
   public class AttackGetPrizeMediator extends PirateMediator
   {
      
      public static const NAME:String = "AttackGetPrizeMediator";
      
      private var herosArr:Array = [];
      
      private var allIntegral:int;
      
      private var currentIntegral:int;
      
      private var costIntegral:int = 0;
      
      public function AttackGetPrizeMediator(param1:Object = null)
      {
         super(NAME,param1);
         this.getView().showHander = this.show;
         this.getView().addEventListener("EXCHANGEPRIZE",this.exchangePrize);
      }
      
      private function exchangePrize(param1:BaseEvent) : void
      {
         var userBagGridNum:int;
         var temp:IBasicInterface;
         var itemName:String;
         var color:uint;
         var itemColor:String;
         var popText:String = null;
         var event:BaseEvent = param1;
         var exchangeId:int = int(event.data[0]);
         var exchangeNum:int = int(event.data[2]);
         var proxy:AttackGetPrizeProxy = facade.retrieveProxy(AttackGetPrizeProxy.NAME) as AttackGetPrizeProxy;
         var exchangeTipsStr:String = Globalization.getString("AttackTeamGroupUpMoudle.1");
         var exchangeTimes:int = proxy.getNum(exchangeId);
         var itemInfo:Object = PrizeExchangeWin.getExchangeInfoByExchangeId(exchangeId);
         var tempId:int = int(itemInfo.tempId);
         var unitIntegral:int = int(itemInfo.integral);
         var lv:int = int(itemInfo.lv);
         var prestige:int = int(itemInfo.prestige);
         var userLv:int = int(MainData.getInstance().groupData.roleModle.level);
         var userPrestige:Number = Number(MainData.getInstance().userData.prestige_num);
         if(itemInfo.limitTimes > 0)
         {
            if(exchangeTimes >= itemInfo.limitTimes)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("AttackTeamGroupUpMoudle.2"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               return;
            }
         }
         if(this.currentIntegral < unitIntegral * exchangeNum)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":exchangeTipsStr,
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         if(userLv < lv)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("AttackTeamGroupUpMoudle.3"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         if(userPrestige < prestige)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("AttackTeamGroupUpMoudle.4"),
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
         if(itemInfo.limitTimes > 0)
         {
            popText = StringUtil.substitute(StringUtil.substitute(Globalization.getString("AttackTeamGroupUpMoudle.6"),itemName,itemColor),itemInfo.limitTimes - exchangeTimes,itemInfo.getNum * exchangeNum);
         }
         else
         {
            popText = StringUtil.substitute(Globalization.getString("AttackTeamGroupUpMoudle.7"),itemName,itemColor,itemInfo.getNum * exchangeNum);
         }
         PopUpCenter.confirmWin(popText,function():void
         {
            sendNotification(NoticeConst.CS_ATTACKEXCHANGEPRIZE,event.data);
         },null,0,true);
      }
      
      private function activeHero_Handler(param1:DataEvent) : void
      {
         var xml:XML = null;
         var event:DataEvent = param1;
         xml = XmlManager.boatBattle_recruit.children().(@htid == event.data)[0];
         if(this.allIntegral < xml.@needScore)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("AttackTeamGroupUpMoudle.8"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         this.costIntegral = xml.@needScore;
         sendNotification(NoticeConst.CS_ATTACKGETHERO,event.data);
      }
      
      private function contHeroNum() : Array
      {
         var _loc4_:int = 0;
         var _loc1_:Array = [];
         var _loc2_:XMLList = XmlManager.boatBattle_recruit.children();
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_.length())
         {
            _loc4_ = int(_loc2_[_loc3_].@htid);
            if(MainData.getInstance().tavernData.hasHero(_loc4_))
            {
               _loc1_.push(MainData.getInstance().tavernData.getHeroInfo(_loc4_));
            }
            else if(MainData.getInstance().groupData.hasHeroByHtid(_loc4_))
            {
               _loc1_.push(MainData.getInstance().groupData.indexHeroByHtid(_loc4_));
            }
            else
            {
               _loc1_.push(new HeroDetailData({"htid":_loc4_}));
            }
            _loc3_++;
         }
         return _loc1_;
      }
      
      public function show(param1:Object) : void
      {
         sendNotification(NoticeConst.CS_ATTACKGETPRIZEINFO);
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Object = null;
         var _loc3_:int = 0;
         switch(param1.getName())
         {
            case NoticeConst.SC_ATTACKGETPRIZEINFO:
               this.getView().prizeShopWin.setHonourShopItem(AttackGetPrizeWin.getPrizeInfo());
               _loc2_ = param1.getBody();
               this.allIntegral = _loc2_.total_point;
               this.currentIntegral = _loc2_.point;
               this.getView().surplusNum.text = String(_loc2_.point);
               break;
            case NoticeConst.SC_ATTACKGETHERO:
               _loc3_ = int(param1.getBody());
               this.getView().surplusNum.text = String(this.currentIntegral);
               this.getView().setData(this.contHeroNum());
               break;
            case NoticeConst.SC_ATTACKEXCHANGEPRIZE:
               _loc2_ = param1.getBody();
               this.getView().prizeShopWin.setHonourShopItem(AttackGetPrizeWin.getPrizeInfo());
               this.currentIntegral -= int(_loc2_);
               this.getView().surplusNum.text = String(this.currentIntegral);
               this.getView()._exchangeWin.close();
         }
      }
      
      override public function onRegister() : void
      {
         facade.registerProxy(new AttackGetPrizeProxy());
         facade.registerCommand(NoticeConst.CS_ATTACKGETPRIZEINFO,AttackGetPrizeCommand);
         facade.registerCommand(NoticeConst.CS_ATTACKGETHERO,AttackGetPrizeCommand);
         facade.registerCommand(NoticeConst.CS_ATTACKEXCHANGEPRIZE,AttackGetPrizeCommand);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_ATTACKGETPRIZEINFO,NoticeConst.SC_ATTACKGETHERO,NoticeConst.SC_ATTACKEXCHANGEPRIZE];
      }
      
      public function getView() : AttackGetPrizeWin
      {
         return this.viewComponent as AttackGetPrizeWin;
      }
   }
}

