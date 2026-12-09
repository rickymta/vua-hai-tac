package game.data.uionSkill
{
   import game.data.BindableData;
   import game.manager.XmlManager;
   import game.net.NetConst;
   
   public class UnionSkillData extends BindableData
   {
      
      public var skillObj:Object;
      
      private var propertyFixIdArr:Array = [];
      
      private var propertyFixNumArr:Array = [];
      
      public var petsArr:Array = [];
      
      public function UnionSkillData()
      {
         super();
      }
      
      override protected function getRemoteMethod() : String
      {
         return NetConst.CS_UNION_TECHINFO;
      }
      
      override protected function parseProtoData(param1:Object) : void
      {
         if(param1 != null)
         {
            this.skillObj = param1;
         }
         this.upDataValue(this.skillObj.level);
      }
      
      public function proPertyValue(param1:int) : int
      {
         if(this.propertyFixIdArr.length == 0)
         {
            return 0;
         }
         var _loc2_:int = this.propertyFixIdArr.indexOf(param1);
         if(_loc2_ != -1)
         {
            return this.propertyFixNumArr[_loc2_];
         }
         return 0;
      }
      
      public function upDataValue(param1:Object) : void
      {
         var obj:* = undefined;
         var skillId:int = 0;
         var skillLv:int = 0;
         var propId:int = 0;
         var addValue:int = 0;
         var propValue:int = 0;
         var curObj:Object = param1;
         this.propertyFixIdArr = [];
         this.propertyFixNumArr = [];
         for(obj in curObj)
         {
            skillId = int(obj);
            skillLv = int(curObj[obj]);
            propId = int(XmlManager.unionSkillXml.children().(@id == skillId).attribute("addatrid"));
            addValue = int(XmlManager.unionSkillXml.children().(@id == skillId).attribute("addition"));
            propValue = int(skillLv * addValue);
            this.propertyFixIdArr.push(propId);
            this.propertyFixNumArr.push(propValue);
         }
      }
   }
}

