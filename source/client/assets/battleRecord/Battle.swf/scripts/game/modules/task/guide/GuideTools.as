package game.modules.task.guide
{
   import game.data.openSwitch.OpenSwitchEnum;
   import game.manager.XmlManager;
   import game.modules.guide.manager.GuideManager;
   import game.modules.guide.step.Step;
   import util.Globalization;
   
   public class GuideTools
   {
      
      private static var _ins:GuideTools;
      
      public static const tips1:String = Globalization.getString("Gl.29");
      
      public static const tips2:String = Globalization.getString("Gl.30");
      
      public static const tips3:String = Globalization.getString("Gl.31");
      
      public static const tips4:String = Globalization.getString("Gl.32");
      
      public static const tips5:String = Globalization.getString("Gl.33");
      
      public static const tips6:String = Globalization.getString("Gl.34");
      
      public static const worldTalkId:int = 595;
      
      private var talkTaskArr:Array = [15,16,26,17,22,1037,19,21,25,1004,31,23,24,32];
      
      private var talkIdPUBArr:Array = [54,370,106,580,577];
      
      private var talkIdEXPLOREArr:Array = [84];
      
      private var talkId:*;
      
      private var dicTalkFinish:Object;
      
      private var dicTalkAccept:Object;
      
      public var guideNpcid:int = 8;
      
      public function GuideTools()
      {
         super();
      }
      
      public static function get ins() : GuideTools
      {
         if(!_ins)
         {
            _ins = new GuideTools();
         }
         return _ins;
      }
      
      public function getTopTips(param1:int) : String
      {
         var _loc2_:String = "";
         switch(param1)
         {
            case OpenSwitchEnum.step7:
               _loc2_ = Globalization.getString("Gl.35");
               break;
            case OpenSwitchEnum.step23:
               _loc2_ = Globalization.getString("Gl.36");
               break;
            case OpenSwitchEnum.step7:
               _loc2_ = Globalization.getString("Gl.37");
               break;
            case OpenSwitchEnum.step6:
               _loc2_ = Globalization.getString("Gl.38");
         }
         return _loc2_;
      }
      
      public function init() : void
      {
         this.initTalk();
      }
      
      public function initTalk() : void
      {
         var _loc2_:XML = null;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         this.dicTalkFinish = {};
         this.dicTalkAccept = {};
         var _loc1_:int = 0;
         while(_loc1_ < this.talkTaskArr.length)
         {
            _loc2_ = XmlManager.taskConf[this.talkTaskArr[_loc1_]];
            _loc3_ = int(_loc2_.@acceptTalkId);
            _loc4_ = int(_loc2_.@finishTalkId);
            if(_loc3_)
            {
               this.dicTalkAccept[_loc3_] = true;
            }
            if(_loc4_)
            {
               this.dicTalkFinish[_loc4_] = true;
            }
            _loc1_++;
         }
      }
      
      public function isGuideTask(param1:int) : Boolean
      {
         return this.talkTaskArr.indexOf(param1) != -1;
      }
      
      private function getY(param1:int) : Number
      {
         return 157 + param1 * 22;
      }
      
      public function getTalkGuide(param1:int) : Object
      {
         var _loc2_:Object = null;
         if(this.dicTalkAccept[param1])
         {
            _loc2_ = {
               "tips":tips2,
               "y":this.getY(0)
            };
         }
         else if(this.dicTalkFinish[param1])
         {
            _loc2_ = {
               "tips":tips3,
               "y":this.getY(0)
            };
         }
         else if(GuideManager.getInstance().isGuide(Step.PUB) && this.talkIdPUBArr.indexOf(param1) != -1)
         {
            _loc2_ = {
               "tips":Globalization.getString("Gl.39"),
               "y":this.getY(0)
            };
         }
         else if(GuideManager.getInstance().isGuide(Step.TALK) && this.talkIdEXPLOREArr.indexOf(param1) != -1)
         {
            _loc2_ = {
               "tips":Globalization.getString("ui.13"),
               "y":this.getY(0)
            };
         }
         return _loc2_;
      }
   }
}

