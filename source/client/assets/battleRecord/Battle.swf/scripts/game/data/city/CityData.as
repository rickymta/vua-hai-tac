package game.data.city
{
   import game.data.BindableData;
   import game.net.NetConst;
   import mx.events.PropertyChangeEvent;
   
   public class CityData extends BindableData
   {
      
      private var _571542291newTownID:int;
      
      public function CityData()
      {
         super();
      }
      
      override protected function getRemoteMethod() : String
      {
         return NetConst.CS_CITY_ENTERTOWNLIST;
      }
      
      override protected function parseProtoData(param1:Object) : void
      {
         var _loc2_:int = 0;
         for each(_loc2_ in param1)
         {
            this.addNewTownIDToLisit(_loc2_);
         }
      }
      
      public function getEnterTownList() : Array
      {
         return $protoData as Array;
      }
      
      public function alreadyGoInTown(param1:int) : Boolean
      {
         var _loc2_:Array = $protoData as Array;
         return _loc2_.indexOf(param1) != -1;
      }
      
      public function addNewTownIDToLisit(param1:int) : void
      {
         if(this.getEnterTownList().indexOf(param1) == -1)
         {
            $protoData.push(param1);
            this.newTownID = param1;
         }
      }
      
      override public function getOpenSwitchEnums() : Array
      {
         return [];
      }
      
      [Bindable(event="propertyChange")]
      public function get newTownID() : int
      {
         return this._571542291newTownID;
      }
      
      public function set newTownID(param1:int) : void
      {
         var _loc2_:Object = this._571542291newTownID;
         if(_loc2_ !== param1)
         {
            this._571542291newTownID = param1;
            if(this.hasEventListener("propertyChange"))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"newTownID",_loc2_,param1));
            }
         }
      }
   }
}

