package game.data.formation
{
   import game.manager.XmlManager;
   
   public final class FormationManager
   {
      
      private static var formationOpenLvSort:Array;
      
      private static var _protoData:XML;
      
      public function FormationManager()
      {
         super();
      }
      
      public static function initFormationInfo(param1:XML) : void
      {
         var _loc2_:XML = null;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         _protoData = param1;
         formationOpenLvSort = new Array();
         for each(_loc2_ in param1.children())
         {
            formationOpenLvSort.push(int(_loc2_.@openLv));
         }
         _loc3_ = int(formationOpenLvSort.length);
         _loc4_ = 0;
         while(_loc4_ < _loc3_)
         {
            _loc5_ = 0;
            while(_loc5_ < _loc3_ - _loc4_ - 1)
            {
               if(formationOpenLvSort[_loc5_] > formationOpenLvSort[_loc5_ + 1])
               {
                  _loc6_ = int(formationOpenLvSort[_loc5_]);
                  formationOpenLvSort[_loc5_] = formationOpenLvSort[_loc5_ + 1];
                  formationOpenLvSort[_loc5_ + 1] = _loc6_;
               }
               _loc5_++;
            }
            _loc4_++;
         }
      }
      
      public static function getFormationBaseInfoByID(param1:int) : FormationData
      {
         var formationID:int = param1;
         if(!_protoData)
         {
            initFormationInfo(XmlManager.getXml("formation"));
         }
         if(!_protoData.children().(@id == formationID).length())
         {
            throw new Error("阵形" + formationID + "不存在");
         }
         return new FormationData(XML(_protoData.children().(@id == formationID)));
      }
      
      public static function getNextFormationOpenLvByFormationNum(param1:int) : int
      {
         if(!_protoData)
         {
            initFormationInfo(XmlManager.getXml("formation"));
         }
         if(formationOpenLvSort.length > param1)
         {
            return formationOpenLvSort[param1];
         }
         return 0;
      }
      
      public static function getFormationDataByOpenLv(param1:int, param2:int) : Array
      {
         var xml:XMLList = null;
         var formations:Array = null;
         var formation:XML = null;
         var formationDt:FormationData = null;
         var lv:int = param1;
         var roleID:int = param2;
         xml = _protoData.children().(@openLv == lv);
         formations = [];
         for each(formation in xml)
         {
            formationDt = getFormationBaseInfoByID(int(formation.@id));
            formationDt.heroList = [0,0,0,0,0,0,0,0,0];
            formationDt.level = 1;
            if(formationDt.openPositionLv[0] >= 1)
            {
               formationDt.heroList[formationDt.openSort[0]] = roleID;
            }
            formations.push(formationDt);
         }
         return formations;
      }
      
      public static function getFormationCostByID(param1:int) : FormationCostData
      {
         var formationCostID:int = param1;
         return new FormationCostData(XmlManager.costConf.children().(@id == formationCostID));
      }
   }
}

