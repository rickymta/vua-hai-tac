package groupswitchmodule.mvc.model
{
   import game.Environment;
   import game.data.MainData;
   import game.items.ItemManager;
   import game.mvc.NoticeConst;
   import groupswitchmodule.mvc.model.vo.DataVO;
   import groupswitchmodule.mvc.view.utils.GL;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.IProxy;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class DataProxy extends Proxy implements IProxy
   {
      
      public static const NAME:String = "groupswitchmodule.mvc.model.DataProxy";
      
      private var _dataVO:DataVO = new DataVO();
      
      public function DataProxy()
      {
         this._dataVO.dataSourceNeedNum = 2;
         this._dataVO.dataSelectGroup = -1;
         super(NAME,this._dataVO);
      }
      
      public function getNeedDataSourceNum() : int
      {
         return this._dataVO.dataSourceNeedNum;
      }
      
      public function getDataSourceReadyNum() : int
      {
         return this._dataVO.dataSourceReadyNum;
      }
      
      public function updateDataSourceReadyNum() : void
      {
         ++this._dataVO.dataSourceReadyNum;
         this.checkDataReady();
      }
      
      public function checkDataReady() : void
      {
         if(this.getDataSourceReadyNum() == this.getNeedDataSourceNum())
         {
            sendNotification(NoticeConst.GROUP_SWITCH_DATA_READY);
         }
      }
      
      public function dataCommonReady() : void
      {
         this._dataVO.dataGoodName = ItemManager.getInstance().getItemTemplate(String(this._dataVO.dataGoodID)).namespace1::name;
         this._dataVO.dataGoodNum = MainData.getInstance().bagData.userBag.numItems(this._dataVO.dataGoodID);
         this.updateDataSourceReadyNum();
      }
      
      public function dataConfigReady(param1:XML, param2:Vector.<Vector.<String>>) : void
      {
         this._dataVO.dataFreeNum = int(param1.@freefrequency);
         this._dataVO.dataFreeEnd = Environment.openSeverTime + int(param1.@openservetimelimit) * 86400000;
         this._dataVO.dataBaseGold = int(param1.@needbasegold);
         this._dataVO.dataIncrementalGold = int(param1.@increasinggold);
         this._dataVO.dataCD = int(param1.@coolingtime) * 1000;
         var _loc3_:Array = String(param1.@needgoods).split("|");
         this._dataVO.dataGoodID = _loc3_[0];
         this._dataVO.dataNeedGoodNum = _loc3_[1];
         this._dataVO.dataGroupInfo = param2;
         this.updateDataSourceReadyNum();
      }
      
      public function radioText() : Vector.<String>
      {
         var _loc1_:int = 2;
         if(this._dataVO.dataFreeNum != 0 && this._dataVO.dataFreeNum - MainData.getInstance().userData.groupSwitchFree != 0 && TimeManager.getInstance().getTime() < this._dataVO.dataFreeEnd)
         {
            _loc1_ = 3;
         }
         var _loc2_:Vector.<String> = new Vector.<String>(_loc1_,true);
         _loc2_[0] = this.goldSwitch();
         _loc2_[1] = this.goodSwitch();
         if(_loc1_ == 3)
         {
            _loc2_[2] = this.freeSwitch();
         }
         return _loc2_;
      }
      
      public function goldSwitch() : String
      {
         return Globalization.getString(GL.GOLD_SWITCH) + " <font color=\'#FFF600\'>" + this.needGold() + "</font>" + Globalization.getString(GL.GOLD);
      }
      
      public function needGold() : int
      {
         return this._dataVO.dataBaseGold + MainData.getInstance().userData.groupSwitchGold * this._dataVO.dataIncrementalGold;
      }
      
      public function goodSwitch() : String
      {
         return Globalization.getString(GL.GOOD_SWITCH) + " <font color=\'#00FF00\'>[" + this._dataVO.dataGoodName + "]</font><font color=\'#FF0000\'>" + this._dataVO.dataNeedGoodNum + "/" + this._dataVO.dataGoodNum + "</font>";
      }
      
      public function freeSwitch() : String
      {
         return Globalization.getString(GL.FREE_SWITCH) + " " + Globalization.getString(GL.REMAIN) + (this._dataVO.dataFreeNum - MainData.getInstance().userData.groupSwitchFree);
      }
      
      public function check() : String
      {
         var _loc1_:String = "";
         if(this._dataVO.dataSelectGroup == -1)
         {
            _loc1_ = Globalization.getString(GL.CHOOSE);
         }
         else if(MainData.getInstance().userData.guild_id)
         {
            _loc1_ = Globalization.getString(GL.NO_CONSORTIA);
         }
         else if(this._dataVO.dataSelectRadio == 0 && MainData.getInstance().userData.gold_num < this.needGold())
         {
            _loc1_ = StringUtil.substitute(Globalization.getString(GL.NOT_ENOUGH),Globalization.getString(GL.GOLD));
         }
         else if(this._dataVO.dataSelectRadio == 1 && this._dataVO.dataGoodNum < this._dataVO.dataNeedGoodNum)
         {
            _loc1_ = StringUtil.substitute(Globalization.getString(GL.NOT_ENOUGH),this._dataVO.dataGoodName);
         }
         return _loc1_;
      }
      
      public function get dataVO() : DataVO
      {
         return this._dataVO;
      }
   }
}

namespace namespace1 = "game.items.framework.interfaces:IBasicInterface";
