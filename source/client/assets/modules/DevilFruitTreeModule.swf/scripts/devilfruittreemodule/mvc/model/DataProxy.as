package devilfruittreemodule.mvc.model
{
   import devilfruittreemodule.mvc.model.vo.DataVO;
   import devilfruittreemodule.mvc.view.utils.GL;
   import game.data.*;
   import game.items.framework.items.Item;
   import game.items.framework.items.ItemFactory;
   import game.manager.XmlManager;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.IProxy;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.ModelUtilities;
   import util.time.TimeManager;
   
   public class DataProxy extends Proxy implements IProxy
   {
      
      public static const NAME:String = "devilfruittreemodule.mvc.model.DataProxy";
      
      private var _dataVO:DataVO;
      
      public function DataProxy()
      {
         super(NAME);
         this._dataVO = new DataVO();
         this._dataVO.refreshCD = new Vector.<Number>(2,true);
         this._dataVO.treeSayCD = new Vector.<Number>(2,true);
      }
      
      public function dataCommonReady() : void
      {
         this._xmlConfig();
      }
      
      private function _xmlConfig() : void
      {
         var todayDonationTime:Vector.<String>;
         var dayNum:int;
         var vipRatio:int;
         var xmlList:XMLList = null;
         var node:XML = null;
         var i:int = 0;
         var len:int = 0;
         var startTime:Number = NaN;
         var endTime:Number = NaN;
         var nowTime:Number = Number(TimeManager.getInstance().getTime());
         xmlList = XmlManager.getXml("daimonapple").children();
         i = xmlList.length() - 1;
         while(i > -1)
         {
            node = xmlList[i];
            startTime = Number(ModelUtilities.timeStringToNumber(String(node.@startTime)));
            endTime = Number(ModelUtilities.timeStringToNumber(String(node.@endTime)));
            if(nowTime >= startTime && nowTime <= endTime)
            {
               break;
            }
            i--;
         }
         this._dataVO.showArrowLevel = int(node.@guide);
         this._dataVO.levelLimit = String(node.@levelLimit);
         todayDonationTime = Vector.<String>(String(node.@donationTime).split("|"));
         this._dataVO.todayDonationStartTime = ModelUtilities.hoursMinSecTimeStringToNumber(todayDonationTime[0],TimeManager.getInstance().getTime());
         this._dataVO.todayDonationEndTime = ModelUtilities.hoursMinSecTimeStringToNumber(todayDonationTime[1],TimeManager.getInstance().getTime());
         this._dataVO.noTodayDonationTimeTip = StringUtil.substitute(GL.TIP_NO_DAY_DONATION_TIME,Number(todayDonationTime[0].substring(0,2)),Number(todayDonationTime[1].substring(0,2)));
         dayNum = int(node.@donationCycle);
         this._dataVO.donationEndTime = ModelUtilities.hoursMinSecTimeStringToNumber(todayDonationTime[1],startTime) + (dayNum - 1) * 86400000;
         this._dataVO.overDonationEndTimeTip = StringUtil.substitute(GL.TIP_OVER_DONATION_END_TIME,dayNum);
         vipRatio = int(String(node.@vipRatio).split("|")[MainData.getInstance().userData.vip]);
         this._dataVO.todayDonationMaxBelly = int(node.@belly) * vipRatio;
         this._dataVO.bellyRatio = int(node.@bellyRatio);
         this._dataVO.goldRatio = int(node.@goldRatio);
         this._dataVO.bellyInk = Vector.<int>(String(node.@bellyInk).split("|"));
         this._dataVO.goldInk = Vector.<int>(String(node.@goldInk).split("|"));
         this._dataVO.refreshCDGold = int(node.@goldCD);
         xmlList = XmlManager.getXml("daimonapple_lv").children();
         len = xmlList.length();
         this._dataVO.treeLevelStyle = new Vector.<int>(len,true);
         this._dataVO.treeLevelUpStyle = new Vector.<int>(len,true);
         this._dataVO.treeLevelGrow = new Vector.<Number>(len,true);
         i = len - 1;
         while(i > -1)
         {
            node = xmlList[i];
            this._dataVO.treeLevelStyle[i] = int(node.@expressionForm);
            this._dataVO.treeLevelUpStyle[i] = int(node.@levelUp);
            this._dataVO.treeLevelGrow[i] = int(node.@grown);
            i--;
         }
         xmlList = XmlManager.getXml("treechatTips").children();
         len = xmlList.length();
         this._dataVO.treeLines = new Vector.<String>(len,true);
         i = len - 1;
         while(i > -1)
         {
            node = xmlList[i];
            this._dataVO.treeLines[i] = String(node.@text);
            i--;
         }
         this._dataVO.refreshCDDuration = int(XmlManager.vipConfing.vip.(@level == MainData.getInstance().userData.vip)[0].@daimonapple_cd) * 1000;
         (facade.retrieveProxy(ServiceProxy.NAME) as ServiceProxy).initData();
      }
      
      public function initData(param1:Object) : void
      {
         this._dataVO.todayMyTotalDonationBelly = param1.belly_num;
         if(ModuleData.allEventMyTotalDonation > int(param1.all_contribute_num))
         {
            this.setAllEventMyTotalDonation(ModuleData.allEventMyTotalDonation);
         }
         else
         {
            this.setAllEventMyTotalDonation(int(param1.all_contribute_num));
         }
         this.treeSayTime();
         sendNotification(NoticeConst.MUTEX_IS_LIVE_FALSE_SCENE_DATA_READY);
      }
      
      public function refreshCDUpdate(param1:Number) : void
      {
         var _loc2_:Number = Number(TimeManager.getInstance().getTime());
         var _loc3_:Number = Number(TimeManager.setTimezoneOffset(param1).time);
         if(_loc3_ > _loc2_)
         {
            this._dataVO.refreshCD[0] = _loc2_;
            this._dataVO.refreshCD[1] = _loc3_;
         }
      }
      
      public function userRank(param1:String, param2:String, param3:Array) : void
      {
         var _loc6_:String = null;
         var _loc4_:int = int(param3.length);
         var _loc5_:Vector.<Vector.<String>> = new Vector.<Vector.<String>>(_loc4_,true);
         var _loc7_:* = int(_loc4_ - 1);
         while(_loc7_ > -1)
         {
            _loc6_ = "";
            if(param3[_loc7_].server_name)
            {
               _loc6_ = param3[_loc7_].server_name;
            }
            _loc5_[_loc7_] = Vector.<String>([param3[_loc7_].uname,param3[_loc7_].contribute_num,_loc6_]);
            _loc5_[_loc7_].fixed = true;
            _loc7_--;
         }
         sendNotification(NoticeConst.DEVIL_FRUIT_TREE_TOP,[0,_loc5_,param1,MainData.getInstance().userData.uname,param2]);
      }
      
      public function guildRank(param1:String, param2:String, param3:Array) : void
      {
         var _loc6_:String = null;
         var _loc4_:int = int(param3.length);
         var _loc5_:Vector.<Vector.<String>> = new Vector.<Vector.<String>>(_loc4_,true);
         var _loc7_:* = int(_loc4_ - 1);
         while(_loc7_ > -1)
         {
            _loc6_ = "";
            if(param3[_loc7_].server_name)
            {
               _loc6_ = param3[_loc7_].server_name;
            }
            _loc5_[_loc7_] = Vector.<String>([param3[_loc7_].guild_name,param3[_loc7_].contribute_num,_loc6_]);
            _loc5_[_loc7_].fixed = true;
            _loc7_--;
         }
         if(MainData.getInstance().userData.guild_id)
         {
            sendNotification(NoticeConst.DEVIL_FRUIT_TREE_TOP,[1,_loc5_,param1,MainData.getInstance().userData.guild_name,param2]);
         }
         else
         {
            sendNotification(NoticeConst.DEVIL_FRUIT_TREE_TOP,[1,_loc5_,"","",""]);
         }
      }
      
      public function recentlyContribute(param1:Array) : void
      {
         sendNotification(NoticeConst.DEVIL_FRUIT_TREE_RECENTLY_CONTRIBUTE,param1);
      }
      
      public function contribute(param1:Array) : void
      {
         var _loc2_:Object = null;
         var _loc3_:* = undefined;
         var _loc4_:Item = null;
         switch(param1[0])
         {
            case 0:
               _loc2_ = param1[2];
               for(_loc3_ in _loc2_)
               {
                  _loc4_ = ItemFactory.creatItem(_loc2_[_loc3_]);
                  MainData.getInstance().bagData.getBagByGridIndex(_loc3_).addGrid(_loc3_,_loc4_);
               }
               break;
            case 1:
               MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - param1[2];
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":StringUtil.substitute(GL.SEND_TIP,param1[2] + GL.GOLD,param1[1]),
                  "textFormat":TextFormatLib.format_0x00FF00_14px
               });
               break;
            case 2:
               MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num - param1[2];
               this._dataVO.todayMyTotalDonationBelly += param1[2];
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":StringUtil.substitute(GL.SEND_TIP,param1[2] + GL.BELLY,param1[1]),
                  "textFormat":TextFormatLib.format_0x00FF00_14px
               });
         }
         this.updateTreeTotalGrow(this._dataVO.treeTotalGrow + param1[1]);
         sendNotification(NoticeConst.DEVIL_FRUIT_TREE_RECENTLY_CONTRIBUTE,[{
            "uid":MainData.getInstance().userData.uid,
            "uname":MainData.getInstance().userData.uname,
            "contribute_type":param1[0],
            "contribute_point":param1[1]
         }]);
         this.setAllEventMyTotalDonation(this._dataVO.allEventMyTotalDonation + param1[1]);
         this.setNowEventMyTotalDonation(this._dataVO.nowEventMyTotalDonation + param1[1]);
         sendNotification(NoticeConst.DEVIL_FRUIT_TREE_MY_DONATION,[param1[0],param1[1]]);
      }
      
      public function updateTreeTotalGrow(param1:Number) : void
      {
         ModuleData.treeTotalGrow = this._dataVO.treeTotalGrow = param1;
         this.checkTreeLevel();
      }
      
      public function checkTreeLevel() : void
      {
         var _loc2_:int = 0;
         this._dataVO.treeLevel = 1;
         var _loc1_:* = int(this._dataVO.treeLevelGrow.length - 1);
         while(_loc1_ > -1)
         {
            if(this._dataVO.treeTotalGrow >= this._dataVO.treeLevelGrow[_loc1_])
            {
               this._dataVO.treeLevel = _loc1_ + 1;
               this._dataVO.nowLevelTreeGrow = this._dataVO.treeTotalGrow - this._dataVO.treeLevelGrow[_loc1_];
               if(this._dataVO.treeLevelGrow.length == this._dataVO.treeLevel)
               {
                  this._dataVO.upLevelNeedTreeGrow = -1;
               }
               else
               {
                  this._dataVO.upLevelNeedTreeGrow = this._dataVO.treeLevelGrow[this._dataVO.treeLevel] - this._dataVO.treeLevelGrow[_loc1_];
               }
               if(ModuleData.treeLevel == 0)
               {
                  ModuleData.treeLevel = this._dataVO.treeLevel;
               }
               _loc2_ = 0;
               if(this._dataVO.treeLevel > ModuleData.treeLevel)
               {
                  _loc2_ = this._dataVO.treeLevelUpStyle[this._dataVO.treeLevel - 2];
               }
               sendNotification(NoticeConst.DEVIL_FRUIT_TREE_GROW,_loc2_);
               ModuleData.treeLevel = this._dataVO.treeLevel;
               break;
            }
            _loc1_--;
         }
      }
      
      public function treeSayTime() : void
      {
         var _loc1_:int = 30000;
         var _loc2_:int = 90000;
         var _loc3_:int = 6000;
         this._dataVO.treeSayCD[0] = TimeManager.getInstance().getTime() + Math.floor(Math.random() * (_loc2_ - _loc1_ + 1)) + _loc1_;
         this._dataVO.treeSayCD[1] = this._dataVO.treeSayCD[0] + _loc3_;
      }
      
      public function treeSayContent() : String
      {
         return this._dataVO.treeLines[Math.floor(Math.random() * this._dataVO.treeLines.length)];
      }
      
      public function donationCheck(param1:int = 0, param2:int = 0) : String
      {
         var _loc3_:String = null;
         var _loc4_:Number = Number(TimeManager.getInstance().getTime());
         if(_loc4_ >= this._dataVO.donationEndTime)
         {
            _loc3_ = this._dataVO.overDonationEndTimeTip;
         }
         else if(_loc4_ < this._dataVO.todayDonationStartTime || _loc4_ > this._dataVO.todayDonationEndTime)
         {
            _loc3_ = this._dataVO.noTodayDonationTimeTip;
         }
         else if(param1 == 1)
         {
            if(param2 == 0)
            {
               _loc3_ = GL.SEND_NEED_NUM + this._dataVO.goldInk[0] + GL.GOLD;
            }
            else if(param2 > MainData.getInstance().userData.gold_num)
            {
               _loc3_ = GL.TIP_NO_GOLD;
            }
         }
         else if(param1 == 2)
         {
            if(param2 == 0)
            {
               _loc3_ = GL.SEND_NEED_NUM + this._dataVO.bellyInk[0] + GL.BELLY;
            }
            else if(param2 + this._dataVO.todayMyTotalDonationBelly > this._dataVO.todayDonationMaxBelly)
            {
               _loc3_ = StringUtil.substitute(GL.TIP_OVER_DONATION_MAX_BELLY,this._dataVO.todayDonationMaxBelly - this._dataVO.todayMyTotalDonationBelly);
            }
            else if(param2 > MainData.getInstance().userData.belly_num)
            {
               _loc3_ = GL.TIP_NO_BELLY;
            }
         }
         return _loc3_;
      }
      
      public function killRefreshCDGold() : int
      {
         return Math.ceil((this._dataVO.refreshCD[1] - TimeManager.getInstance().getTime()) / 1000 / this._dataVO.refreshCDGold);
      }
      
      public function killRefreshCD(param1:int) : void
      {
         MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - param1;
         sendNotification(NoticeConst.DEVIL_FRUIT_TREE_KILL_REFRESH_CD);
      }
      
      public function setAllEventMyTotalDonation(param1:int) : void
      {
         ModuleData.allEventMyTotalDonation = this._dataVO.allEventMyTotalDonation = param1;
      }
      
      public function setNowEventMyTotalDonation(param1:int) : void
      {
         ModuleData.nowEventMyTotalDonation = this._dataVO.nowEventMyTotalDonation = param1;
      }
      
      public function setNowEventMyGuildTotalDonation(param1:int) : void
      {
         ModuleData.nowEventMyGuildTotalDonation = this._dataVO.nowEventMyGuildTotalDonation = param1;
      }
      
      public function get dataVO() : DataVO
      {
         return this._dataVO;
      }
   }
}

