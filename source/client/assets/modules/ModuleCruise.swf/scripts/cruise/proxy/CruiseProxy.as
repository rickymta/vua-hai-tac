package cruise.proxy
{
   import cruise.manager.CruiseManager;
   import game.data.MainData;
   import game.items.framework.items.Item;
   import game.items.framework.items.ItemFactory;
   import game.modules.CommonProxy;
   import game.modules.chat.msgInfo.MessageReceive;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.ext.font.TextFormatLib;
   import mx.utils.StringUtil;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   
   public class CruiseProxy extends Proxy
   {
      
      public static var rewradStartIndex:int;
      
      public static const NAME:String = "cruise.proxy.CruiseProxy";
      
      public static var isNeedAddReward:Boolean = false;
      
      private var _curLineInfoArr:Array = [];
      
      private var _curLineNodeArr:Array = [];
      
      private var _addPrintStone:int = 0;
      
      private var _addRecoverStone:int = 0;
      
      public function CruiseProxy()
      {
         super(NAME);
      }
      
      private function updateCurMapId() : void
      {
         var _loc3_:Object = null;
         if(this.surStep <= 0)
         {
            return;
         }
         var _loc1_:int = this.totalStep - this.surStep;
         var _loc2_:int = int(this._curLineInfoArr.length);
         var _loc4_:int = _loc1_;
         while(_loc4_ < _loc2_)
         {
            _loc3_ = this._curLineInfoArr[_loc4_];
            --data.node_info.left_cruise;
            if(data.node_info.left_cruise <= 0)
            {
               data.node_info.left_cruise = 0;
            }
            data.node_info.node = _loc3_.node;
            if(_loc3_.hasOwnProperty("task") && Boolean(_loc3_.task.hasOwnProperty("fortuitousType")))
            {
               if(int(_loc3_.task.fortuitousType) > 0)
               {
                  return;
               }
            }
            _loc4_++;
         }
      }
      
      private function findMoveNodes(param1:int = 0) : Array
      {
         var _loc2_:int = this.totalStep - this.surStep;
         return this._curLineNodeArr.slice(param1,_loc2_);
      }
      
      private function setNodeLineInfo() : void
      {
         var _loc2_:* = undefined;
         var _loc1_:Object = data.node_info.node_info;
         this._curLineInfoArr.length = 0;
         this._curLineNodeArr.length = 0;
         for(_loc2_ in _loc1_)
         {
            this._curLineInfoArr.push(_loc1_[_loc2_]);
            this._curLineNodeArr.push(int(_loc1_[_loc2_].node));
         }
      }
      
      private function throwBackHandler(param1:Object, param2:Boolean = true) : void
      {
         var _loc5_:* = undefined;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc9_:Item = null;
         if(this.surFreeTimes <= 0)
         {
            _loc6_ = CruiseManager.getGoldTotalTimes();
            _loc7_ = _loc6_ - this.surGoldTimes;
            _loc8_ = CruiseManager.getCostGoldByTimes(_loc7_);
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - _loc8_;
            --data.gold_dice_times;
         }
         else
         {
            --data.free_dice_times;
         }
         data.node_info.num = param1.num;
         data.node_info.left_cruise = param1.left_cruise;
         data.node_info.node_info = param1.node_info;
         this.setNodeLineInfo();
         var _loc3_:Array = [this.curMapNode];
         _loc3_ = _loc3_.concat(this.findMoveNodes());
         data.node_info.node = param1.node;
         var _loc4_:Object = param1.bagInfo;
         for(_loc5_ in _loc4_)
         {
            _loc9_ = ItemFactory.creatItem(_loc4_[_loc5_]);
            MainData.getInstance().bagData.setGridItem(_loc5_,_loc9_);
         }
         rewradStartIndex = 0;
         isNeedAddReward = true;
         sendNotification(NoticeConst.SC_THROW_DICE_CRUISE,{
            "diceNum":param1.num,
            "moveNodeArr":_loc3_,
            "isPlay":param2
         });
      }
      
      public function get signStone() : int
      {
         return data.carved_stone;
      }
      
      public function set signStone(param1:int) : void
      {
         data.carved_stone = param1;
      }
      
      public function get recoverStone() : int
      {
         return data.reduction_stone;
      }
      
      public function get surFreeTimes() : int
      {
         return data.free_dice_times;
      }
      
      public function get surGoldTimes() : int
      {
         return data.gold_dice_times;
      }
      
      public function get curMapNode() : int
      {
         return data.node_info.node;
      }
      
      public function get totalStep() : int
      {
         return data.node_info.num;
      }
      
      public function get surStep() : int
      {
         return data.node_info.left_cruise;
      }
      
      public function get curFortuitousType() : int
      {
         if(this._curLineInfoArr.length == 0)
         {
            return 0;
         }
         var _loc1_:int = this.totalStep - this.surStep - 1;
         var _loc2_:Object = this._curLineInfoArr[_loc1_];
         if(!_loc2_.hasOwnProperty("task"))
         {
            return 0;
         }
         if(!_loc2_.task.hasOwnProperty("fortuitousType"))
         {
            return 0;
         }
         return _loc2_.task.fortuitousType;
      }
      
      public function get curFortuitousId() : int
      {
         if(this._curLineInfoArr.length == 0)
         {
            return 0;
         }
         var _loc1_:int = this.totalStep - this.surStep - 1;
         var _loc2_:Object = this._curLineInfoArr[_loc1_];
         if(!_loc2_.hasOwnProperty("task"))
         {
            return 0;
         }
         if(!_loc2_.task.hasOwnProperty("fortuitousId"))
         {
            return 0;
         }
         return _loc2_.task.fortuitousId;
      }
      
      public function addReward(param1:Array) : String
      {
         var _loc3_:Object = null;
         var _loc4_:Array = null;
         var _loc5_:Object = null;
         var _loc6_:String = null;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc2_:String = "";
         if(!param1)
         {
            return _loc2_;
         }
         for each(_loc3_ in param1)
         {
            if(int(_loc3_.type) == 5)
            {
               _loc4_ = _loc3_.value;
               for each(_loc5_ in _loc4_)
               {
                  _loc6_ = MessageReceive.getItemColorName(int(_loc5_.id));
                  _loc2_ += StringUtil.substitute(Globalization.getString("mystreySail.11"),_loc6_,int(_loc5_.num)) + "\n";
               }
            }
            else
            {
               _loc7_ = int(_loc3_.value);
               if(int(_loc3_.type) == 23)
               {
                  data.carved_stone += _loc7_;
                  this._addPrintStone = _loc7_;
               }
               if(int(_loc3_.type) == 24)
               {
                  data.reduction_stone += _loc7_;
                  this._addRecoverStone = _loc7_;
               }
               if(int(_loc3_.type) == 6 || int(_loc3_.type) == 7)
               {
                  _loc8_ = int(MainData.getInstance().groupData.roleModle.level);
                  _loc7_ *= _loc8_;
               }
               _loc2_ += CruiseManager.addRewardByType(int(_loc3_.type),_loc7_);
            }
         }
         return _loc2_;
      }
      
      public function getCuriseInfo() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_GET_CRUISEINFO,this.getCruiseInfoBack);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GET_CRUISEINFO,new SocketCallback(NetConst.RE_GET_CRUISEINFO));
      }
      
      private function getCruiseInfoBack(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_GET_CRUISEINFO,this.getCruiseInfoBack);
         if(param1.data != "err")
         {
            setData(param1.data);
            this.setNodeLineInfo();
            sendNotification(NoticeConst.SC_GET_CRUISEINFO);
         }
      }
      
      public function throwDice() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_THROW_DICE_CRUISE,this.throwDiceBack);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_THROW_DICE_CRUISE,new SocketCallback(NetConst.RE_THROW_DICE_CRUISE));
      }
      
      private function throwDiceBack(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_THROW_DICE_CRUISE,this.throwDiceBack);
         if(param1.data != "err")
         {
            this.throwBackHandler(param1.data,CruiseManager.isOpenCruiseEffect);
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("mystreySail.5"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
         }
      }
      
      public function chooseDirection(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_CHOOSE_DIRECTION_CRUISE,this.chooseDirectionBack);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_CHOOSE_DIRECTION_CRUISE,new SocketCallback(NetConst.RE_CHOOSE_DIRECTION_CRUISE,[param1]),param1);
      }
      
      private function chooseDirectionBack(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:Object = null;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:Array = null;
         var _loc8_:Array = null;
         var _loc9_:CommonProxy = null;
         var _loc10_:Array = null;
         var _loc11_:Object = null;
         var _loc12_:* = undefined;
         var _loc13_:int = 0;
         var _loc14_:String = null;
         var _loc15_:Array = null;
         var _loc16_:Item = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_CHOOSE_DIRECTION_CRUISE,this.chooseDirectionBack);
         if(param1.data != "err")
         {
            _loc2_ = int(param1.callbackParames[0]);
            _loc3_ = CruiseManager.getChooseDirectionGold(_loc2_);
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - _loc3_;
            _loc4_ = param1.data;
            _loc5_ = this.curMapNode;
            data.node_info.num = _loc4_.num;
            data.node_info.node_info = _loc4_.node_info;
            this.setNodeLineInfo();
            _loc6_ = this.totalStep - this.surStep;
            data.node_info.left_cruise = _loc4_.left_cruise;
            _loc7_ = this.findMoveNodes(_loc6_);
            data.node_info.node = _loc4_.node;
            _loc8_ = CruiseManager.ramifyIsland();
            _loc9_ = facade.retrieveProxy(CommonProxy.NAME) as CommonProxy;
            _loc10_ = _loc9_.userConfigDic[CruiseManager.CHOOSE_DIRECTION_CONFIG];
            if(_loc10_ != null && _loc10_.length != 0)
            {
               _loc13_ = _loc8_.indexOf(_loc5_);
               _loc14_ = _loc10_[_loc13_];
               _loc15_ = _loc14_.split(",");
               if(int(_loc15_[0]) == 0 && int(_loc15_[1]) != -1)
               {
                  _loc15_[1] = -1;
                  _loc10_[_loc13_] = _loc15_[0] + "," + _loc15_[1];
                  sendNotification(NoticeConst.SAVE_USER_CONFIG,{
                     "key":CruiseManager.CHOOSE_DIRECTION_CONFIG,
                     "value":_loc10_,
                     "flag":null,
                     "isSave":true
                  });
               }
            }
            _loc11_ = _loc4_.bagInfo;
            for(_loc12_ in _loc11_)
            {
               _loc16_ = ItemFactory.creatItem(_loc11_[_loc12_]);
               MainData.getInstance().bagData.setGridItem(_loc12_,_loc16_);
            }
            rewradStartIndex = _loc6_;
            isNeedAddReward = true;
            sendNotification(NoticeConst.SC_CHOOSE_DIRECTION_CRUISE,{
               "preNode":_loc5_,
               "moveNode":_loc7_,
               "chooseNode":_loc2_
            });
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("mystreySail.5"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
         }
      }
      
      public function answer(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_ANSWER_CRUISE,this.answerBack);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_ANSWER_CRUISE,new SocketCallback(NetConst.RE_ANSWER_CRUISE,[param1]),this.curMapNode,param1);
      }
      
      private function answerBack(param1:SocketDataEvent) : void
      {
         var _loc2_:XML = null;
         var _loc3_:Object = null;
         var _loc4_:* = undefined;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:Array = null;
         var _loc8_:Item = null;
         var _loc9_:String = null;
         var _loc10_:String = null;
         var _loc11_:Array = null;
         var _loc12_:String = null;
         var _loc13_:Array = null;
         var _loc14_:Array = null;
         var _loc15_:String = null;
         var _loc16_:Array = null;
         var _loc17_:String = null;
         var _loc18_:Number = NaN;
         var _loc19_:int = 0;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_ANSWER_CRUISE,this.answerBack);
         if(param1.data.ret == "ok")
         {
            _loc2_ = CruiseManager.getFortuitousXML(this.curFortuitousType,this.curFortuitousId);
            if(!_loc2_)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("mystreySail.10"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               return;
            }
            _loc3_ = param1.data.bagInfo;
            for(_loc4_ in _loc3_)
            {
               _loc8_ = ItemFactory.creatItem(_loc3_[_loc4_]);
               MainData.getInstance().bagData.setGridItem(_loc4_,_loc8_);
            }
            _loc5_ = int(param1.callbackParames[0]);
            if(this.curFortuitousType == 1)
            {
               _loc9_ = _loc2_.attribute("question" + _loc5_ + "Reward");
               if(_loc9_ != "")
               {
                  _loc10_ = Globalization.getString("equipment.11") + "\n";
                  _loc11_ = _loc9_.split(",");
                  for each(_loc12_ in _loc11_)
                  {
                     _loc13_ = _loc12_.split("|");
                     if(int(_loc13_[0]) == 5 || int(_loc13_[0]) == 20)
                     {
                        _loc14_ = String(_loc13_[1]).split("@");
                        for each(_loc15_ in _loc14_)
                        {
                           _loc16_ = _loc15_.split("#");
                           if(int(_loc16_[1]) != 0)
                           {
                              _loc17_ = MessageReceive.getItemColorName(int(_loc16_[0]));
                              _loc10_ += StringUtil.substitute(Globalization.getString("mystreySail.11"),_loc17_,int(_loc16_[1]));
                           }
                        }
                     }
                     else
                     {
                        _loc18_ = Number(_loc13_[1]);
                        if(int(_loc13_[0]) == 6 || int(_loc13_[0]) == 7)
                        {
                           _loc19_ = int(MainData.getInstance().groupData.roleModle.level);
                           _loc18_ *= _loc19_;
                        }
                        if(int(_loc13_[0]) == 23)
                        {
                           data.carved_stone += _loc18_;
                           this._addPrintStone = _loc18_;
                        }
                        if(int(_loc13_[0]) == 24)
                        {
                           data.reduction_stone += _loc18_;
                           this._addRecoverStone = _loc18_;
                        }
                        _loc10_ += CruiseManager.addRewardByType(int(_loc13_[0]),_loc18_);
                     }
                  }
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":_loc10_,
                     "textFormat":TextFormatLib.format_0x00FF00_14px
                  });
               }
               else
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("mystreySail.12"),
                     "textFormat":TextFormatLib.format_0xFF0000_14px
                  });
               }
            }
            _loc6_ = this.totalStep - this.surStep;
            _loc7_ = [this.curMapNode];
            this.updateCurMapId();
            _loc7_ = _loc7_.concat(this.findMoveNodes(_loc6_));
            this._curLineInfoArr[_loc6_ - 1].task.fortuitousType = 0;
            rewradStartIndex = _loc6_;
            isNeedAddReward = true;
            sendNotification(NoticeConst.SC_ANSWER_CRUISE,_loc7_);
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("mystreySail.10"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
         }
      }
      
      public function selectPoint(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_SELECT_POINT_CRUISE,this.selectPointBack);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_SELECT_POINT_CRUISE,new SocketCallback(NetConst.RE_SELECT_POINT_CRUISE,[param1]),param1);
      }
      
      private function selectPointBack(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_SELECT_POINT_CRUISE,this.selectPointBack);
         if(param1.data != "err")
         {
            _loc2_ = CruiseManager.getChoosePointGold();
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - _loc2_;
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":StringUtil.substitute(Globalization.getString("mystreySail.17"),param1.callbackParames[0]),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
            this.throwBackHandler(param1.data,false);
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("mystreySail.16"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
         }
      }
      
      public function get addPrintStone() : int
      {
         return this._addPrintStone;
      }
      
      public function set addPrintStone(param1:int) : void
      {
         this._addPrintStone = param1;
      }
      
      public function get addRecoverStone() : int
      {
         return this._addRecoverStone;
      }
      
      public function set addRecoverStone(param1:int) : void
      {
         this._addRecoverStone = param1;
      }
      
      public function get curLineInfoArr() : Array
      {
         return this._curLineInfoArr;
      }
   }
}

