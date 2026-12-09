package captain.mvc.proxy
{
   import captain.mvc.data.MasterAndVassalGroupData;
   import captain.mvc.data.VassalData;
   import game.data.MainData;
   import game.xmlParsers.vassal.ITrainVassalProject;
   import game.xmlParsers.vassal.TrainVassalItemManager;
   import mx.utils.StringUtil;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   
   public class VassalDataProxy extends Proxy
   {
      
      public static const NAME:String = "captain.mvc.proxy.VassalDataProxy";
      
      private var vassalsData:MasterAndVassalGroupData;
      
      public function VassalDataProxy(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         this.vassalsData = new MasterAndVassalGroupData();
      }
      
      override public function onRemove() : void
      {
         this.vassalsData.clearAllVassle();
         this.vassalsData = null;
      }
      
      override public function setData(param1:Object) : void
      {
         super.setData(param1);
         this.vassalsData.parseProtoData(param1);
      }
      
      public function getVassalLeftTrainNumByID(param1:int) : int
      {
         return this.vassalsData.train_num_per_vassal - this.vassalsData.getVassaleByID(param1).train_num;
      }
      
      public function getMaxTrainNumPerDay() : int
      {
         return this.vassalsData.train_num_per_vassal;
      }
      
      public function addTrainNumByID(param1:int) : void
      {
         this.vassalsData.getVassaleByID(param1).train_num = this.vassalsData.getVassaleByID(param1).train_num + 1;
         --this.vassalsData.allVassalLeftTrainNum;
      }
      
      public function addMasterBellyNum(param1:int) : void
      {
         MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num + param1;
      }
      
      public function getTrainVassalInfo(param1:int, param2:int, param3:int, param4:int) : String
      {
         var _loc5_:String = MainData.getInstance().userData.uname;
         var _loc6_:String = this.vassalsData.getVassaleByID(param1).uname;
         var _loc7_:String = TrainVassalItemManager.instance.getTrainVassalProjectByID(param2).printInfo(_loc5_,_loc6_);
         var _loc8_:String = StringUtil.substitute(Globalization.getString("sail.53"),param3,_loc6_,param4);
         return _loc7_ + _loc8_;
      }
      
      public function removeVassal(param1:int) : void
      {
         var _loc2_:VassalData = this.vassalsData.getVassaleByID(param1);
         this.vassalsData.removeVassal(_loc2_);
      }
      
      public function getVassalByID(param1:int) : VassalData
      {
         return this.vassalsData.getVassaleByID(param1);
      }
      
      public function getVassalList() : Vector.<VassalData>
      {
         return this.vassalsData.vassalList;
      }
      
      public function getTrainList() : Vector.<ITrainVassalProject>
      {
         return TrainVassalItemManager.instance.getTrainVassalProjectList();
      }
      
      public function getMaster() : VassalData
      {
         return this.vassalsData.master;
      }
      
      public function isMaster(param1:int) : Boolean
      {
         return this.vassalsData.isMaster(param1);
      }
   }
}

