package WeekCardModule.proxys
{
   import WeekCardModule.proxys.vo.DataVO;
   import WeekCardModule.proxys.vo.RewardVO;
   import WeekCardModule.utils.GL;
   import game.Environment;
   import game.manager.XmlManager;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketDataEvent;
   import mx.utils.StringUtil;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.ModelUtilities;
   import util.TextStyle;
   import util.time.TimeManager;
   
   public class DataProxy extends Proxy
   {
      
      public static const NAME:String = "WeekCardModule.proxys.DataProxy";
      
      private var _dataVO:DataVO;
      
      public function DataProxy(param1:String = null)
      {
         super(NAME);
      }
      
      override public function onRegister() : void
      {
         this._dataVO = new DataVO();
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_GET_WEEK_CARD_INFO,this.getWeekCardInfoHandler);
      }
      
      override public function onRemove() : void
      {
         super.onRemove();
      }
      
      private function getWeekCardInfoHandler(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_GET_WEEK_CARD_INFO,this.getWeekCardInfoHandler);
         if(param1.error == "ok" && param1.data != "fail")
         {
            this.parseXmlConfigByTime(param1.data.buytime);
         }
      }
      
      private function parseXmlConfigByTime(param1:Number) : void
      {
         var _loc3_:XML = null;
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc9_:* = 0;
         var _loc13_:RewardVO = null;
         var _loc14_:Array = null;
         var _loc15_:Array = null;
         var _loc16_:Array = null;
         var _loc2_:XMLList = XmlManager.weekCardXml.children();
         var _loc4_:Number = Number(ModelUtilities.timeArrayToNumber(String(Environment.loadingParams.openDateTime).split("-")));
         var _loc8_:Number = TimeManager.getInstance().getTime() / 1000;
         _loc9_ = int(_loc2_.length() - 1);
         while(_loc9_ > -1)
         {
            _loc3_ = _loc2_[_loc9_];
            _loc6_ = ModelUtilities.timeStringToNumber(String(_loc3_.@starttime)) / 1000;
            _loc7_ = ModelUtilities.timeStringToNumber(String(_loc3_.@endtime)) / 1000;
            if(param1)
            {
               if(param1 > _loc6_ && param1 < _loc7_)
               {
                  if(_loc8_ > _loc6_ && _loc8_ < _loc7_)
                  {
                     this._dataVO.inEventTime = true;
                  }
                  break;
               }
            }
            else if(_loc8_ > _loc6_ && _loc8_ < _loc7_)
            {
               this._dataVO.inEventTime = true;
               break;
            }
            _loc9_--;
         }
         if(this._dataVO.inEventTime)
         {
            _loc15_ = ModelUtilities.timeStringToArray(String(_loc3_.@starttime));
            _loc16_ = ModelUtilities.timeStringToArray(String(_loc3_.@endtime));
            this._dataVO.eventTime = StringUtil.substitute(GL.TIME,_loc15_[0],_loc15_[1],_loc15_[2],_loc15_[3],_loc15_[4],_loc15_[5]) + TextStyle.CHAR_HYPHEN + StringUtil.substitute(GL.TIME,_loc16_[0],_loc16_[1],_loc16_[2],_loc16_[3],_loc16_[4],_loc16_[5]);
         }
         this._dataVO.startTime = _loc6_;
         this._dataVO.endTime = _loc7_;
         this._dataVO.needGold = _loc3_.@need_gold;
         this._dataVO.days = _loc3_.@days;
         this._dataVO.cost_gold = _loc3_.@cost_gold;
         var _loc10_:String = _loc3_.@day_reward;
         var _loc11_:Array = _loc10_.split(",");
         var _loc12_:int = int(_loc11_.length);
         _loc9_ = 0;
         while(_loc9_ < _loc12_)
         {
            _loc13_ = new RewardVO();
            _loc14_ = String(_loc11_[_loc9_]).split("|");
            _loc13_.id = _loc14_[0];
            _loc13_.num = _loc14_[1];
            this._dataVO.rewardList.push(_loc13_);
            _loc9_++;
         }
         sendNotification(NoticeConst.INIT_WEEK_CARD_INFO,this._dataVO);
      }
      
      public function getNumItemByItemTemplate(param1:int) : int
      {
         var _loc3_:int = 0;
         var _loc2_:int = int(this._dataVO.rewardList.length);
         var _loc4_:int = 0;
         while(_loc4_ < _loc2_)
         {
            if(this._dataVO.rewardList[_loc4_].id == param1)
            {
               _loc3_ = this._dataVO.rewardList[_loc4_].num;
               break;
            }
            _loc4_++;
         }
         return _loc3_;
      }
   }
}

