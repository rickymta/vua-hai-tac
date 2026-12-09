package kingPeakRank.mvc.proxy
{
   import game.data.serviceChallenge.PeakFightState;
   import game.modules.CommonProxy;
   import game.mvc.NoticeConst;
   import kingPeakRank.mvc.proxy.data.RankListVO;
   import kingPeakRank.mvc.utils.KingPeakRankUtil;
   import mmo.utils.GeneralUtil;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.time.TimeManager;
   
   public class RankDataProxy extends Proxy
   {
      
      public static const NAME:String = "kingPeakRank.mvc.proxy.RankDataProxy";
      
      private var _dayContributeDt:RankListVO;
      
      private var _dayPopularDt:RankListVO;
      
      private var _totalPopularDt:RankListVO;
      
      public function RankDataProxy()
      {
         super(NAME);
      }
      
      public function updateDayContributeRank(param1:Object) : void
      {
         this._dayContributeDt = new RankListVO(param1);
      }
      
      public function updateDayPopularRank(param1:Object) : void
      {
         this._dayPopularDt = new RankListVO(param1);
      }
      
      public function updateTotalPopularRank(param1:Object) : void
      {
         this._totalPopularDt = new RankListVO(param1);
      }
      
      public function get dayContributeData() : RankListVO
      {
         return this._dayContributeDt;
      }
      
      public function get dayPopularData() : RankListVO
      {
         return this._dayPopularDt;
      }
      
      public function get totalPopularData() : RankListVO
      {
         return this._totalPopularDt;
      }
      
      public function setRefreshDesTime(param1:int) : void
      {
         var _loc2_:CommonProxy = facade.retrieveProxy(CommonProxy.NAME) as CommonProxy;
         var _loc3_:Object = _loc2_.userConfigDic[KingPeakRankUtil.USERCONFIG_KINGPEAKRANK_REFRESH] || {};
         _loc3_[0] = TimeManager.setTimezoneOffset(TimeManager.getInstance().getTime() + this.getRefreshInterval(param1) * 1000).time / 1000;
         facade.sendNotification(NoticeConst.SAVE_USER_CONFIG,{
            "key":KingPeakRankUtil.USERCONFIG_KINGPEAKRANK_REFRESH,
            "value":_loc3_,
            "isSave":true
         });
      }
      
      private function getRefreshInterval(param1:int) : int
      {
         var _loc2_:XML = PeakFightState.getXML();
         return int(_loc2_.@cool_time);
      }
      
      public function getRefreshCountDown(param1:int) : int
      {
         var _loc2_:Number = this.getRefreshDesTime(param1);
         var _loc3_:int = _loc2_ > 0 ? int((TimeManager.setTimezoneOffset(_loc2_ * 1000).time - TimeManager.getInstance().getTime()) / 1000) : 0;
         if(_loc3_ < 0)
         {
            _loc3_ = 0;
         }
         return _loc3_;
      }
      
      private function getRefreshDesTime(param1:int) : Number
      {
         var _loc2_:CommonProxy = facade.retrieveProxy(CommonProxy.NAME) as CommonProxy;
         var _loc3_:Object = _loc2_.userConfigDic[KingPeakRankUtil.USERCONFIG_KINGPEAKRANK_REFRESH];
         if(!_loc3_)
         {
            return 0;
         }
         return Number(_loc3_[0]);
      }
      
      public function getAwardCountDown(param1:int) : int
      {
         var _loc2_:String = this.getAwardDesTime(param1);
         var _loc3_:Date = new Date(TimeManager.getInstance().getTime());
         var _loc4_:Number = _loc3_.time;
         var _loc5_:Date = this.getDesDate(param1,_loc3_,_loc2_);
         var _loc6_:int = (_loc5_.time - _loc4_) / 1000;
         if(_loc6_ <= 0)
         {
            _loc6_ += 60 * 60 * 24;
         }
         return _loc6_;
      }
      
      private function getAwardDesTime(param1:int) : String
      {
         var _loc2_:XML = PeakFightState.getXML();
         var _loc3_:Array = _loc2_.@popular_reward_time.split("|");
         return String(_loc3_[param1]);
      }
      
      private function getDesDate(param1:int, param2:Date, param3:String) : Date
      {
         var _loc4_:String = null;
         var _loc5_:String = null;
         switch(param1)
         {
            case KingPeakRankUtil.TAB_DAY_CONTRIBUTION:
            case KingPeakRankUtil.TAB_DAY_PLAYER_POPULARITY:
               return GeneralUtil.parseTime(param2,param3);
            case KingPeakRankUtil.TAB_TOTAL_PLAYER_POPULARITY:
               _loc4_ = this.getKingPeakEndTime();
               _loc5_ = _loc4_.substr(0,_loc4_.length - 6).concat(param3);
               return GeneralUtil.parseDate(_loc5_);
            default:
               return param2;
         }
      }
      
      private function getKingPeakEndTime() : String
      {
         var _loc1_:XML = PeakFightState.getXML();
         var _loc2_:Array = _loc1_.@first_Time.split(",");
         var _loc3_:Array = _loc2_[_loc2_.length - 1].split("|");
         return _loc3_[_loc3_.length - 1];
      }
   }
}

