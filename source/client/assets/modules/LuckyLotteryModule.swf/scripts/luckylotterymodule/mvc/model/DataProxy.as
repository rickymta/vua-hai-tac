package luckylotterymodule.mvc.model
{
   import flash.geom.Point;
   import game.data.*;
   import game.items.ItemManager;
   import game.items.ItemQualityInfo;
   import game.items.framework.interfaces.IBasicInterface;
   import game.manager.UrlManager;
   import game.manager.XmlManager;
   import game.modules.chat.msgInfo.MessageReceive;
   import game.mvc.NoticeConst;
   import luckylotterymodule.mvc.model.vo.DataVO;
   import luckylotterymodule.mvc.model.vo.GridVO;
   import luckylotterymodule.mvc.model.vo.RewardVO;
   import luckylotterymodule.mvc.view.utils.GL;
   import luckylotterymodule.mvc.view.utils.Texture;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.IProxy;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.ChineseString;
   import util.Globalization;
   import util.ModelUtilities;
   
   public class DataProxy extends Proxy implements IProxy
   {
      
      public static const NAME:String = "luckylotterymodule.mvc.model.DataProxy";
      
      private var _dataVO:DataVO = new DataVO();
      
      public function DataProxy()
      {
         super(NAME,this._dataVO);
      }
      
      public function dataCommonReady() : void
      {
         this._xmlConfig();
      }
      
      private function _xmlConfig() : void
      {
         var clothesRewards:Array;
         var outCoordinates:Vector.<Point>;
         var innerCoordinates:Vector.<Point>;
         var start:Array;
         var out:Array;
         var inner:Array;
         var xmlList:XMLList = null;
         var node:XML = null;
         var i:int = 0;
         var rewardVO:RewardVO = null;
         var clothesRewardsID:Array = null;
         var times:Array = null;
         xmlList = XmlManager.ernie_reward.ernie_reward;
         i = xmlList.length() - 1;
         while(i > -1)
         {
            node = xmlList[i];
            rewardVO = new RewardVO();
            rewardVO.id = int(node.@id);
            rewardVO.info = String(node.@info);
            rewardVO.quality = int(node.@quality);
            if(String(node.@item) == "")
            {
               rewardVO.tip = rewardVO.info;
            }
            else
            {
               rewardVO.good = Vector.<int>(String(node.@item).split("|"));
               rewardVO.good.fixed = true;
               rewardVO.IGood = ItemManager.getInstance().getItemTemplate(String(rewardVO.good[0]));
               rewardVO.tip = rewardVO.IGood;
            }
            rewardVO.gold = int(node.@gold);
            rewardVO.execution = int(node.@execution);
            rewardVO.prestige = int(node.@prestige);
            rewardVO.elementStone = int(node.@jewelryelement);
            rewardVO.energyStone = int(node.@jewelryenergy);
            rewardVO.belly = int(node.@belly1);
            rewardVO.bellyLeve = int(node.@belly2);
            rewardVO.experience = int(node.@experience1);
            rewardVO.experienceLeve = int(node.@experience2);
            rewardVO.freeTimes = int(node.@times);
            rewardVO.toInner = int(node.@enter);
            rewardVO.type = int(node.@type);
            switch(rewardVO.type)
            {
               case 1:
                  if(rewardVO.bellyLeve)
                  {
                     rewardVO.bellyLeve *= MainData.getInstance().groupData.roleModle.level;
                     rewardVO.num = ChineseString.desNumbyScale(rewardVO.bellyLeve);
                  }
                  else
                  {
                     rewardVO.num = ChineseString.desNumbyScale(rewardVO.belly);
                  }
                  if(rewardVO.toInner)
                  {
                     rewardVO.icon = Texture.TO_INNER_GRID;
                     rewardVO.num = "";
                  }
                  else
                  {
                     rewardVO.icon = Texture.GIFT_BELLY;
                  }
                  break;
               case 2:
                  rewardVO.icon = Texture.GIFT_EXPERENCE;
                  if(rewardVO.experienceLeve)
                  {
                     rewardVO.experienceLeve *= MainData.getInstance().groupData.roleModle.level;
                     rewardVO.num = ChineseString.desNumbyScale(rewardVO.experienceLeve);
                  }
                  else
                  {
                     rewardVO.num = ChineseString.desNumbyScale(rewardVO.experience);
                  }
                  break;
               case 3:
                  rewardVO.icon = Texture.GIFT_GOLD;
                  rewardVO.num = String(rewardVO.gold);
                  break;
               case 4:
                  rewardVO.icon = Texture.GIFT_EXECUTION;
                  rewardVO.num = String(rewardVO.execution);
                  break;
               case 5:
                  rewardVO.icon = Texture.GIFT_PRESTIGE;
                  rewardVO.num = String(rewardVO.prestige);
                  break;
               case 6:
                  rewardVO.icon = Texture.GIFT_ELEMENT_STONE;
                  rewardVO.num = String(rewardVO.elementStone);
                  break;
               case 7:
                  rewardVO.icon = Texture.GIFT_ENERGY_STONE;
                  rewardVO.num = String(rewardVO.energyStone);
                  break;
               case 8:
                  rewardVO.icon = UrlManager.getItemImgUrl(rewardVO.IGood.itemSmall);
                  if(rewardVO.good[1] > 1)
                  {
                     rewardVO.num = String(rewardVO.good[1]);
                  }
            }
            this._dataVO.rewards[String(rewardVO.id)] = rewardVO;
            i--;
         }
         node = XmlManager.ernie.ernie[0];
         this._dataVO.levelLimit = int(node.@levelLimit);
         this._dataVO.firstRewardFreeTimes = int(node.@freetimes);
         this._dataVO.eventTime = this._timeFormat(ModelUtilities.timeStringToArray(String(node.@beginTime))) + " --\n" + this._timeFormat(ModelUtilities.timeStringToArray(String(node.@endTime)));
         this._dataVO.info = String(node.@info);
         this._dataVO.singleGold = int(node.@gold);
         this._dataVO.batch = Vector.<int>(String(node.@batch).split("|"));
         this._dataVO.batch.fixed = true;
         clothesRewards = String(node.@htid).split(",");
         i = clothesRewards.length - 1;
         while(i > -1)
         {
            clothesRewardsID = String(clothesRewards[i]).split("|");
            if(MainData.getInstance().groupData.roleModle.htid == clothesRewardsID[0])
            {
               this._dataVO.clothesRewardID = clothesRewardsID[1];
               break;
            }
            i--;
         }
         outCoordinates = Vector.<Point>([new Point(42,66),new Point(124,66),new Point(206,66),new Point(288,66),new Point(370,66),new Point(452,66),new Point(534,66),new Point(534,148),new Point(534,230),new Point(534,312),new Point(534,394),new Point(452,394),new Point(370,394),new Point(288,394),new Point(206,394),new Point(124,394),new Point(42,394),new Point(42,312),new Point(42,230),new Point(42,148)]);
         outCoordinates.fixed = true;
         innerCoordinates = Vector.<Point>([new Point(126,154),new Point(206,154),new Point(288,154),new Point(370,154),new Point(452,154),new Point(452,230),new Point(452,306),new Point(370,306),new Point(288,306),new Point(206,306),new Point(126,306),new Point(126,230)]);
         innerCoordinates.fixed = true;
         start = String(node.@start).split(",");
         out = String(node.@outprize).split("|");
         this._dataVO.outGrids = this._grids(start[0],out,outCoordinates,false);
         inner = String(node.@insideprize).split("|");
         this._dataVO.innerGrids = this._grids(start[1],inner,innerCoordinates,true);
         times = String(XmlManager.vipConfing.vip.(@level == MainData.getInstance().userData.vip)[0].@ernie).split("|");
         this._dataVO.freeTimesMax = times[0];
         this._dataVO.goldTimesMax = times[1];
         (facade.retrieveProxy(ServiceProxy.NAME) as ServiceProxy).initData();
      }
      
      private function _timeFormat(param1:Array) : String
      {
         return param1[0] + "-" + param1[1] + "-" + param1[2] + " " + param1[3] + ":" + param1[4] + ":" + param1[5];
      }
      
      private function _grids(param1:int, param2:Array, param3:Vector.<Point>, param4:Boolean) : Vector.<GridVO>
      {
         var _loc10_:int = 0;
         var _loc11_:int = 0;
         var _loc12_:RewardVO = null;
         var _loc13_:GridVO = null;
         var _loc5_:Vector.<GridVO> = new Vector.<GridVO>();
         var _loc6_:int = int(param2.length);
         var _loc7_:int = param1 + _loc6_;
         var _loc8_:int = param1 - 1;
         var _loc9_:int = int(param3.length);
         var _loc14_:int = _loc8_;
         while(_loc14_ < _loc7_)
         {
            _loc13_ = new GridVO();
            _loc10_ = int(_loc5_.length);
            if(_loc10_)
            {
               _loc11_ = int(param2[_loc10_ - 1]);
               if(_loc11_ == this._dataVO.clothesGridID)
               {
                  _loc11_ = this._dataVO.clothesRewardID;
               }
               _loc13_.reward = this._dataVO.rewards[String(_loc11_)];
            }
            else
            {
               _loc12_ = new RewardVO();
               _loc12_.quality = 1;
               _loc12_.tip = "";
               if(param4)
               {
                  _loc12_.icon = Texture.INNER_GRID_START;
                  _loc13_.reward = this._dataVO.rewards[String(this._dataVO.innerStart)] = _loc12_;
               }
               else
               {
                  _loc12_.icon = Texture.OUT_GRID_START;
                  _loc13_.reward = this._dataVO.rewards[String(this._dataVO.outStart)] = _loc12_;
               }
            }
            _loc13_.coordinate = param3[_loc14_ % _loc9_];
            _loc5_[_loc10_] = _loc13_;
            _loc14_++;
         }
         return _loc5_;
      }
      
      public function initDataReady(param1:Object) : void
      {
         this._dataVO.freeRemainingTimes = param1.coins;
         this._dataVO.goldRemainingTimes = this._dataVO.goldTimesMax - param1.gold_play_times;
         if(this._dataVO.goldRemainingTimes < 0)
         {
            this._dataVO.goldRemainingTimes = 0;
         }
         this._dataVO.inner = param1.inner_circle;
         sendNotification(NoticeConst.MUTEX_IS_LIVE_FALSE_WINDOW_DATA_READY);
      }
      
      public function reward(param1:Object, param2:Boolean = false, param3:int = 1) : void
      {
         var _loc4_:int = 0;
         var _loc5_:Array = null;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc10_:int = 0;
         var _loc11_:int = 0;
         var _loc12_:int = 0;
         var _loc13_:int = 0;
         var _loc15_:RewardVO = null;
         var _loc16_:String = null;
         var _loc19_:String = null;
         var _loc20_:IBasicInterface = null;
         var _loc21_:* = 0;
         if(this._dataVO.freeRemainingTimes)
         {
            if(param3 > this._dataVO.freeRemainingTimes)
            {
               param3 -= this._dataVO.freeRemainingTimes;
               this._dataVO.freeRemainingTimes = 0;
            }
            else
            {
               this._dataVO.freeRemainingTimes -= param3;
               param3 = 0;
            }
         }
         if(Boolean(this._dataVO.goldRemainingTimes) && Boolean(param3))
         {
            this._dataVO.goldRemainingTimes -= param3;
         }
         this._dataVO.playType = int(this._dataVO.inner);
         this._dataVO.rewardGoods = new Vector.<Vector.<int>>();
         if(param1 is Array)
         {
            _loc5_ = param1 as Array;
            this._dataVO.playGrid = null;
            if(this._dataVO.inner)
            {
               _loc4_ = 1;
            }
            this._dataVO.inner = param2;
         }
         else
         {
            _loc5_ = [param1];
            if(this._dataVO.inner)
            {
               this._dataVO.inner = false;
            }
            if(this._dataVO.playType)
            {
               this._dataVO.playGrid = this._dataVO.innerGrids;
            }
            else
            {
               this._dataVO.playGrid = this._dataVO.outGrids;
            }
            this._getPlayGridNum(_loc5_[0]);
         }
         var _loc6_:int = int(_loc5_.length);
         var _loc14_:* = 0;
         var _loc17_:* = int(_loc6_ - 1);
         while(_loc17_ > -1)
         {
            if(_loc5_[_loc17_] == this._dataVO.clothesGridID)
            {
               _loc16_ = String(this._dataVO.clothesRewardID);
            }
            else
            {
               _loc16_ = String(_loc5_[_loc17_]);
            }
            _loc15_ = this._dataVO.rewards[_loc16_];
            if(_loc15_.gold)
            {
               _loc7_ += _loc15_.gold;
            }
            if(_loc15_.belly)
            {
               _loc12_ += _loc15_.belly;
            }
            if(_loc15_.bellyLeve)
            {
               _loc12_ += _loc15_.bellyLeve;
            }
            if(_loc15_.experience)
            {
               _loc13_ += _loc15_.experience;
            }
            if(_loc15_.experienceLeve)
            {
               _loc13_ += _loc15_.experienceLeve;
            }
            if(_loc15_.execution)
            {
               _loc8_ += _loc15_.execution;
            }
            if(_loc15_.prestige)
            {
               _loc9_ += _loc15_.prestige;
            }
            if(_loc15_.elementStone)
            {
               _loc10_ += _loc15_.elementStone;
            }
            if(_loc15_.energyStone)
            {
               _loc11_ += _loc15_.energyStone;
            }
            if(_loc15_.toInner)
            {
               _loc14_++;
            }
            if(Boolean(_loc15_.good) && Boolean(_loc15_.good.length))
            {
               this._mergeGoods(_loc15_.good,this._dataVO.rewardGoods);
            }
            _loc17_--;
         }
         if(this._dataVO.rewardGoods.length)
         {
            this._dataVO.rewardGoods.fixed = true;
         }
         var _loc18_:String = "";
         if(this._dataVO.playGrid == null)
         {
            _loc14_ += _loc4_;
            if(this._dataVO.inner && Boolean(_loc14_))
            {
               _loc14_--;
            }
            _loc18_ = "<p align=\'center\'>" + StringUtil.substitute(GL.BATCH_IN_OUT_TIMES,_loc6_ - _loc14_,_loc14_) + "</p>\r\n";
         }
         else if(_loc14_)
         {
            this._dataVO.inner = true;
            _loc18_ = "<p align=\'center\'>" + GL.TO_INNER + "</p>\r\n";
         }
         _loc18_ += GL.REWARDS;
         this._dataVO.rewardContent = "";
         if(_loc7_)
         {
            _loc19_ = GL.GOLD + "*<font color=\'#00FF00\'>" + _loc7_ + "</font>";
            this._setRewardContent(_loc19_);
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num + _loc7_;
         }
         if(_loc12_)
         {
            _loc19_ = GL.BELLY + "*<font color=\'#00FF00\'>" + _loc12_ + "</font>";
            this._setRewardContent(_loc19_);
            MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num + _loc12_;
         }
         if(_loc13_)
         {
            _loc19_ = GL.EXP + "*<font color=\'#00FF00\'>" + _loc13_ + "</font>";
            this._setRewardContent(_loc19_);
            MainData.getInstance().userData.experience_num = MainData.getInstance().userData.experience_num + _loc13_;
         }
         if(_loc8_)
         {
            _loc19_ = GL.EXECUTION + "*<font color=\'#00FF00\'>" + _loc8_ + "</font>";
            this._setRewardContent(_loc19_);
            MainData.getInstance().userData.cur_execution = MainData.getInstance().userData.cur_execution + _loc8_;
         }
         if(_loc9_)
         {
            _loc19_ = GL.PRESTIGE + "*<font color=\'#00FF00\'>" + _loc9_ + "</font>";
            this._setRewardContent(_loc19_);
            MainData.getInstance().userData.prestige_num = MainData.getInstance().userData.prestige_num + _loc9_;
         }
         if(_loc10_)
         {
            _loc19_ = GL.ELEMENT_STONE + "*<font color=\'#00FF00\'>" + _loc10_ + "</font>";
            this._setRewardContent(_loc19_);
         }
         if(_loc11_)
         {
            _loc19_ = GL.ENERGY_STONE + "*<font color=\'#00FF00\'>" + _loc11_ + "</font>";
            this._setRewardContent(_loc19_);
         }
         if(Boolean(this._dataVO.rewardGoods) && Boolean(this._dataVO.rewardGoods.length))
         {
            _loc21_ = int(this._dataVO.rewardGoods.length - 1);
            while(_loc21_ > -1)
            {
               _loc20_ = ItemManager.getInstance().getItemTemplate(String(this._dataVO.rewardGoods[_loc21_][0]));
               _loc19_ = "<font color=\'" + MessageReceive.parseColor(ItemQualityInfo.getQualityColor(_loc20_.quality)) + "\'>" + _loc20_.name + "</font>" + "*<font color=\'#00FF00\'>" + this._dataVO.rewardGoods[_loc21_][1] + "</font>";
               this._setRewardContent(_loc19_);
               _loc21_--;
            }
         }
         this._dataVO.rewardContent = _loc18_ + this._dataVO.rewardContent;
         sendNotification(NoticeConst.LUCKY_LOTTERY_UPDATA);
      }
      
      private function _setRewardContent(param1:String) : void
      {
         if(this._dataVO.rewardContent == "")
         {
            this._dataVO.rewardContent = param1;
         }
         else
         {
            this._dataVO.rewardContent += "，" + param1;
         }
      }
      
      private function _getPlayGridNum(param1:int) : void
      {
         var _loc2_:int = 0;
         var _loc3_:* = int(this._dataVO.playGrid.length - 1);
         while(_loc3_ > -1)
         {
            if(param1 == this._dataVO.playGrid[_loc3_].reward.id)
            {
               _loc2_ = _loc3_;
               break;
            }
            _loc3_--;
         }
         this._dataVO.playGridNum = this._dataVO.playGrid.length * 3 + _loc2_ + 1;
      }
      
      private function _mergeGoods(param1:Vector.<int>, param2:Vector.<Vector.<int>>) : void
      {
         var _loc4_:int = 0;
         var _loc3_:Boolean = true;
         var _loc5_:* = int(param2.length - 1);
         while(_loc5_ > -1)
         {
            if(param1[0] == param2[_loc5_][0])
            {
               param2[_loc5_][1] += param1[1];
               _loc3_ = false;
            }
            _loc5_--;
         }
         if(_loc3_)
         {
            _loc4_ = int(param2.length);
            param2[_loc4_] = param1.slice();
            param2[_loc4_].fixed = true;
         }
      }
      
      public function luckyCheck(param1:int, param2:int, param3:Boolean) : String
      {
         var _loc4_:String = null;
         if(param1 <= this._dataVO.freeRemainingTimes)
         {
            param2 = 0;
         }
         if(this._dataVO.freeRemainingTimes + this._dataVO.goldRemainingTimes < 1)
         {
            if(param3)
            {
               _loc4_ = GL.TIP_NO_BATCH_NO_TIMES;
            }
            else
            {
               _loc4_ = GL.ERR_TIMES;
            }
         }
         else if(param1 > this._dataVO.freeRemainingTimes + this._dataVO.goldRemainingTimes)
         {
            _loc4_ = GL.ERR_MAX;
         }
         else if(param2 > MainData.getInstance().userData.gold_num)
         {
            _loc4_ = GL.ERR_GOLD;
         }
         else if(MainData.getInstance().bagData.temBag.getLastGridsNum() + MainData.getInstance().bagData.userBag.getLastGridsNum() < param1)
         {
            _loc4_ = Globalization.getString("bag.81");
         }
         return _loc4_;
      }
      
      public function get dataVO() : DataVO
      {
         return this._dataVO;
      }
   }
}

