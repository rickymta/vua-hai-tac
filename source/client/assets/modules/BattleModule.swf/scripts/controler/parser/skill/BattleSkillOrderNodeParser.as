package controler.parser.skill
{
   public class BattleSkillOrderNodeParser
   {
      
      private var _rootNode:BattleSkillOrderNode;
      
      private const runOneByOneS:String = "O";
      
      private const runOneByOneE:String = "A";
      
      private const runInOneS:String = "I";
      
      private const runInOneE:String = "B";
      
      private const runOneByOneStrickS:String = "P";
      
      private const runOneByOneStrickE:String = "E";
      
      private const animationDot:String = "D";
      
      private const animationS:String = "c";
      
      private const animationE:String = "s";
      
      public function BattleSkillOrderNodeParser()
      {
         super();
      }
      
      public function parseCommand(param1:String) : BattleSkillOrderNode
      {
         this._rootNode = new BattleSkillOrderNode();
         this._rootNode.nodeType = "root";
         this.getCommandLine(param1,this._rootNode);
         return this._rootNode;
      }
      
      private function getCommandLine(param1:String, param2:BattleSkillOrderNode) : void
      {
         var _loc3_:int = 0;
         var _loc4_:BattleSkillOrderNode = null;
         var _loc5_:String = null;
         var _loc6_:String = null;
         if(Boolean(param1) && param1 != "")
         {
            if(this.hasComplexNode(param1))
            {
               _loc5_ = param1.charAt(0);
               if(_loc5_ == this.runOneByOneS)
               {
                  _loc4_ = this.getOrderNode("oneByOne");
                  _loc3_ = this.getNodeEndIndex(this.runOneByOneE,this.runOneByOneS,param1);
               }
               else if(_loc5_ == this.runInOneS)
               {
                  _loc4_ = this.getOrderNode("inOneTime");
                  _loc3_ = this.getNodeEndIndex(this.runInOneE,this.runInOneS,param1);
               }
               else if(_loc5_ == this.runOneByOneStrickS)
               {
                  _loc4_ = this.getOrderNode("oneByOneStrick");
                  _loc3_ = this.getNodeEndIndex(this.runOneByOneStrickE,this.runOneByOneStrickS,param1);
               }
               else if(_loc5_ == this.animationS)
               {
                  _loc3_ = this.getNodeEndIndex(this.animationE,this.animationS,param1);
                  _loc6_ = param1.slice(1,_loc3_);
                  _loc4_ = this.getOrderNode("animation",_loc6_);
               }
               param2.appendChild(_loc4_);
               if(_loc3_ >= param1.length - 1)
               {
                  this.getCommandLine(param1.slice(1,param1.length),_loc4_);
               }
               else
               {
                  if(_loc5_ != this.animationS)
                  {
                     this.getCommandLine(param1.slice(1,_loc3_),_loc4_);
                  }
                  this.getCommandLine(param1.slice(_loc3_ + 1,param1.length),param2);
               }
            }
            else if(param1.charAt(0) == this.animationS)
            {
               _loc3_ = this.getNodeEndIndex(this.animationE,this.animationS,param1);
               _loc4_ = this.getOrderNode("animation",param1.slice(1,_loc3_));
               param2.appendChild(_loc4_);
               if(_loc3_ < param1.length - 1)
               {
                  this.getCommandLine(param1.slice(_loc3_ + 1,param1.length),param2);
               }
            }
         }
      }
      
      private function getNodeEndIndex(param1:String, param2:String, param3:String) : int
      {
         var _loc4_:uint = uint(param3.length);
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:uint = 0;
         while(_loc7_ < _loc4_)
         {
            if(param3.charAt(_loc7_) == param2 && _loc7_ != 0)
            {
               _loc5_++;
            }
            if(param3.charAt(_loc7_) == param1)
            {
               if(_loc6_ >= _loc5_)
               {
                  return _loc7_;
               }
               _loc6_++;
            }
            _loc7_++;
         }
         return -1;
      }
      
      private function getAnimationNode(param1:String, param2:BattleSkillOrderNode) : void
      {
         var _loc5_:String = null;
         var _loc3_:int = this.getNodeEndIndex(this.animationE,this.animationS,param1);
         var _loc4_:String = param1.slice(0,_loc3_ + 1);
         param2.appendChild(this.getOrderNode("animation",_loc4_));
         if(_loc3_ >= param1.length - 1)
         {
            return;
         }
         _loc5_ = param1.slice(_loc3_ + 1,param1.length);
         this.getCommandLine(_loc5_,param2);
      }
      
      private function getOrderNode(param1:String, param2:String = null) : BattleSkillOrderNode
      {
         var _loc3_:BattleSkillOrderNode = new BattleSkillOrderNode();
         _loc3_.nodeType = param1;
         _loc3_.value = param2;
         return _loc3_;
      }
      
      private function hasComplexNode(param1:String) : Boolean
      {
         if(param1.indexOf(this.runInOneS) > -1)
         {
            return true;
         }
         if(param1.indexOf(this.runOneByOneS) > -1)
         {
            return true;
         }
         if(param1.indexOf(this.runOneByOneStrickS) > -1)
         {
            return true;
         }
         return false;
      }
      
      public function get rootNode() : BattleSkillOrderNode
      {
         return this._rootNode;
      }
   }
}

