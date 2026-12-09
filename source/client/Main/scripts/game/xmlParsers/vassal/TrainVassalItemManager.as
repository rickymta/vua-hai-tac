package game.xmlParsers.vassal
{
   import game.data.MainData;
   import game.manager.XmlManager;
   
   public class TrainVassalItemManager
   {
      
      private static var _instance:TrainVassalItemManager;
      
      public function TrainVassalItemManager()
      {
         super();
      }
      
      public static function get instance() : TrainVassalItemManager
      {
         _instance = _instance || new TrainVassalItemManager();
         return _instance;
      }
      
      public function getTrainVassalProjectList() : Vector.<ITrainVassalProject>
      {
         var _loc4_:XML = null;
         var _loc1_:int = MainData.getInstance().groupData.roleModle.level;
         var _loc2_:XML = XmlManager.trainVassalProject;
         var _loc3_:Vector.<ITrainVassalProject> = new Vector.<ITrainVassalProject>();
         for each(_loc4_ in _loc2_.children())
         {
            if(int(_loc4_.@openLv) <= _loc1_)
            {
               _loc3_.push(new TrainVassalProject(_loc4_));
            }
         }
         return _loc3_;
      }
      
      public function getTrainVassalProjectByID(param1:int) : ITrainVassalProject
      {
         var id:int = param1;
         var xml:XML = XmlManager.trainVassalProject;
         return new TrainVassalProject(XML(xml.children().(@projectID == id)));
      }
   }
}

import game.xmlParsers.vassal.ITrainVassalProject;

class TrainVassalProject implements ITrainVassalProject
{
   
   private var _xml:XML;
   
   public function TrainVassalProject(param1:XML)
   {
      super();
      this._xml = param1;
   }
   
   public function get projectID() : int
   {
      return this._xml.@projectID;
   }
   
   public function get projectName() : String
   {
      return this._xml.@projectName;
   }
   
   public function get reward_baseBelly() : int
   {
      return this._xml.@reward_baseBelly;
   }
   
   public function get projectInfo() : String
   {
      return this._xml.@projectInfo;
   }
   
   public function get openLv() : int
   {
      return this._xml.@openLv;
   }
   
   public function get icon() : String
   {
      return this._xml.@icon;
   }
   
   public function printInfo(param1:String, param2:String) : String
   {
      return this.projectInfo.replace(/\{vassal\}/g,param2).replace(/\{host\}/g,param1);
   }
}
