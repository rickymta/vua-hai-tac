package ordeal.mvc.data
{
   import game.manager.XmlManager;
   
   public class MonsterData
   {
      
      public var armyId:String;
      
      public var describe:String;
      
      public var sort:int;
      
      public var tollgate:int;
      
      public var isBoss:Boolean;
      
      public var icon:String;
      
      public var level:int;
      
      public var name:String;
      
      public var info:String;
      
      public var modleName:int;
      
      public function MonsterData(param1:XML)
      {
         var idStr:String;
         var xml:XML = param1;
         super();
         this.armyId = xml.@armyId;
         idStr = xml.@killStateId;
         if(idStr != "")
         {
            this.describe = XmlManager.pertner_state.mountain_second_state.(@id == idStr)[0].@effectDescribe;
         }
         this.sort = int(xml.@sort);
         this.tollgate = int(xml.@tollgate);
         this.isBoss = xml.@armyType == 2;
         this.icon = "heroHeads/" + xml.@iconBig;
         this.level = int(xml.@level);
         this.name = xml.@name;
         this.info = xml.@info;
         this.modleName = int(xml.@modleName);
      }
   }
}

