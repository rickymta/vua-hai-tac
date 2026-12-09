package digtreasuremodule.mvc.model
{
   import digtreasuremodule.mvc.model.vo.DataVO;
   import digtreasuremodule.mvc.view.utils.GL;
   import game.data.*;
   import game.manager.XmlManager;
   import game.mvc.NoticeConst;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.IProxy;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   import util.TextStyle;
   
   public class DataProxy extends Proxy implements IProxy
   {
      
      public static const NAME:String = "digtreasuremodule.mvc.model.DataProxy";
      
      private var _dataVO:DataVO = new DataVO();
      
      public function DataProxy()
      {
         this._dataVO.sourceNeedNum = 2;
         super(NAME,this._dataVO);
      }
      
      private function _updateDataSourceReadyNum() : void
      {
         ++this._dataVO.sourceReadyNum;
         this.dataCheckReady();
      }
      
      public function dataCheckReady() : void
      {
         if(this._dataVO.sourceNeedNum == this._dataVO.sourceReadyNum)
         {
            sendNotification(NoticeConst.DIG_TREASURE_DATA_READY);
         }
      }
      
      public function dataCommonReady() : void
      {
         var config:XML = XmlManager.dig_active.dig_active[0];
         var hid:int = int(MainData.getInstance().groupData.roleModle.htid);
         this._dataConfigReady(config,String(XmlManager.dig_drop.dig_drop.(@hid == MainData.getInstance().groupData.roleModle.htid)[0].@goods).split(TextStyle.CHAR_VERTICAL_BARS));
         this._updateDataSourceReadyNum();
      }
      
      private function _dataConfigReady(param1:XML, param2:Array) : void
      {
         this._dataVO.startTimeArray = String(param1.@openTime).split(TextStyle.CHAR_HYPHEN);
         this._dataVO.endTimeArray = String(param1.@endTime).split(TextStyle.CHAR_HYPHEN);
         this._dataVO.icons = String(param1.@icon).split(TextStyle.CHAR_VERTICAL_BARS);
         this._dataVO.info1 = String(param1.@info1);
         this._dataVO.info2 = String(param1.@info2);
         this._dataVO.freeDraw = int(param1.@freeDraw);
         this._dataVO.spendDraw = int(param1.@spendDraw);
         this._dataVO.chargeDraw = int(param1.@rechargeDraw);
         this._dataVO.digMax = int(param1.@digMax);
         this._dataVO.digGoldSpend = int(param1.@digGoldSpend);
         this._dataVO.digMaxGold = int(param1.@digMaxGold);
         this._dataVO.goods = param2;
      }
      
      public function dataInitReady(param1:Object) : void
      {
         this._dataVO.cumulative = param1.accumSpendGold;
         if(this._dataVO.digGoldSpend)
         {
            this._dataVO.remainderNoGoldDraw = param1.freeNum;
            this._dataVO.remainderGoldDraw = param1.leftNum;
         }
         else
         {
            this._dataVO.remainderNoGoldDraw = param1.freeNum + param1.leftNum;
         }
         this._updateDataSourceReadyNum();
      }
      
      public function eventTime() : String
      {
         return "<font color=\'#FFED89\'>" + Globalization.getString(GL.EVENT_TIME) + "</font> " + this._getTimeString(this._dataVO.startTimeArray) + "---" + this._getTimeString(this._dataVO.endTimeArray);
      }
      
      private function _getTimeString(param1:Array) : String
      {
         return param1[0] + "-" + param1[1] + "-" + param1[2] + " " + param1[3] + ":" + param1[4] + ":" + param1[5];
      }
      
      public function goldPrompt() : String
      {
         return StringUtil.substitute(Globalization.getString(GL.SPEND_GOLD),this._dataVO.digGoldSpend,"1");
      }
      
      public function cumulative() : String
      {
         return StringUtil.substitute(Globalization.getString(GL.CUMULATIVE),this._dataVO.cumulative);
      }
      
      public function remainderFree() : String
      {
         return Globalization.getString(GL.REMAINDER_FREE) + "<font color=\'#00FF00\'>" + this._dataVO.remainderNoGoldDraw + Globalization.getString(GL.TIMES) + "</font>";
      }
      
      public function remainderNoGold() : String
      {
         return Globalization.getString(GL.REMAINDER_NO_GOLD) + "<font color=\'#00FF00\'>" + this._dataVO.remainderNoGoldDraw + Globalization.getString(GL.TIMES) + "</font>";
      }
      
      public function remainderGold() : String
      {
         if(this._dataVO.remainderGoldDraw == -1)
         {
            return Globalization.getString(GL.REMAINDER_GOLD) + "<font color=\'#FFF600\'>" + Globalization.getString(GL.NOT_MAX) + "</font>";
         }
         return Globalization.getString(GL.REMAINDER_GOLD) + "<font color=\'#00FF00\'>" + this._dataVO.remainderGoldDraw + Globalization.getString(GL.TIMES) + "</font>";
      }
      
      public function check() : String
      {
         var _loc1_:String = "";
         if(this._dataVO.digGoldSpend == 0 && this._dataVO.remainderNoGoldDraw == 0 || Boolean(this._dataVO.digGoldSpend && this._dataVO.remainderGoldDraw != -1) && Boolean(this._dataVO.remainderNoGoldDraw + this._dataVO.remainderGoldDraw == 0))
         {
            _loc1_ = Globalization.getString(GL.TIP_NO_DIG);
         }
         else if(Boolean(this._dataVO.digGoldSpend) && Boolean(this._dataVO.remainderNoGoldDraw == 0) && MainData.getInstance().userData.gold_num < this._dataVO.digGoldSpend)
         {
            _loc1_ = Globalization.getString(GL.TIP_NO_GOLD);
         }
         else if(MainData.getInstance().bagData.temBag.getLastGridsNum() + MainData.getInstance().bagData.userBag.getLastGridsNum() < 1)
         {
            _loc1_ = Globalization.getString("bag.81");
         }
         return _loc1_;
      }
      
      public function help() : Array
      {
         return [this._dataVO.info1.replace(TextStyle.R_BR,TextStyle.CHAR_BREAK),this._dataVO.info2.replace(TextStyle.R_BR,TextStyle.CHAR_BREAK)];
      }
      
      public function get dataVO() : DataVO
      {
         return this._dataVO;
      }
   }
}

