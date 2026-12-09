package controler.parser.skill
{
   public class BattleSkillGridOrderNode
   {
      
      private var _nodeType:String;
      
      private var _value:uint;
      
      private var _children:Vector.<BattleSkillGridOrderNode>;
      
      public function BattleSkillGridOrderNode()
      {
         super();
      }
      
      public function get nodeType() : String
      {
         return this._nodeType;
      }
      
      public function set nodeType(param1:String) : void
      {
         this._nodeType = param1;
      }
      
      public function get value() : uint
      {
         return this._value;
      }
      
      public function set value(param1:uint) : void
      {
         this._value = param1;
      }
      
      public function appendChild(param1:BattleSkillGridOrderNode) : void
      {
         !this._children && (this._children = new Vector.<BattleSkillGridOrderNode>());
         this._children.push(param1);
      }
      
      public function get children() : Vector.<BattleSkillGridOrderNode>
      {
         return this._children;
      }
      
      public function get hasChild() : Boolean
      {
         if(Boolean(this._children) && this._children.length > 0)
         {
            return true;
         }
         return false;
      }
   }
}

