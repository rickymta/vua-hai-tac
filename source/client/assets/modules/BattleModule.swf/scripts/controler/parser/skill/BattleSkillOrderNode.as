package controler.parser.skill
{
   public class BattleSkillOrderNode
   {
      
      private var _nodeType:String;
      
      private var _value:String;
      
      private var _children:Vector.<BattleSkillOrderNode>;
      
      public function BattleSkillOrderNode()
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
      
      public function get value() : String
      {
         return this._value;
      }
      
      public function set value(param1:String) : void
      {
         this._value = param1;
      }
      
      public function appendChild(param1:BattleSkillOrderNode) : void
      {
         !this._children && (this._children = new Vector.<BattleSkillOrderNode>());
         this._children.push(param1);
      }
      
      public function get children() : Vector.<BattleSkillOrderNode>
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

