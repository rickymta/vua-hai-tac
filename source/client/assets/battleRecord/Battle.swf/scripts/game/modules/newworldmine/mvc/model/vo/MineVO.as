package game.modules.newworldmine.mvc.model.vo
{
   public class MineVO
   {
      
      private var _inPageNum:int;
      
      private var _id:int;
      
      private var _icon:int;
      
      private var _name:String = "";
      
      private var _output:String = "";
      
      private var _occupantName:String = "";
      
      private var _isNPC:Boolean;
      
      private var _occupantID:int;
      
      private var _occupantIsSelf:Boolean;
      
      private var _occupantInfo:String = "";
      
      private var _occupantFlag:int;
      
      private var _occupantGuildID:int;
      
      private var _occupantGuildIcon:String = "";
      
      private var _occupantGuildName:String = "";
      
      private var _occupationEndTime:Number = 0;
      
      private var _protectionEndTime:Number = 0;
      
      public function MineVO()
      {
         super();
      }
      
      public function get id() : int
      {
         return this._id;
      }
      
      public function set id(param1:int) : void
      {
         this._id = param1;
      }
      
      public function get name() : String
      {
         return this._name;
      }
      
      public function set name(param1:String) : void
      {
         this._name = param1;
      }
      
      public function get output() : String
      {
         return this._output;
      }
      
      public function set output(param1:String) : void
      {
         this._output = param1;
      }
      
      public function get icon() : int
      {
         return this._icon;
      }
      
      public function set icon(param1:int) : void
      {
         this._icon = param1;
      }
      
      public function get occupantIsSelf() : Boolean
      {
         return this._occupantIsSelf;
      }
      
      public function set occupantIsSelf(param1:Boolean) : void
      {
         this._occupantIsSelf = param1;
      }
      
      public function get occupantInfo() : String
      {
         return this._occupantInfo;
      }
      
      public function set occupantInfo(param1:String) : void
      {
         this._occupantInfo = param1;
      }
      
      public function get occupantFlag() : int
      {
         return this._occupantFlag;
      }
      
      public function set occupantFlag(param1:int) : void
      {
         this._occupantFlag = param1;
      }
      
      public function get occupantGuildIcon() : String
      {
         return this._occupantGuildIcon;
      }
      
      public function set occupantGuildIcon(param1:String) : void
      {
         this._occupantGuildIcon = param1;
      }
      
      public function get occupantGuildName() : String
      {
         return this._occupantGuildName;
      }
      
      public function set occupantGuildName(param1:String) : void
      {
         this._occupantGuildName = param1;
      }
      
      public function get occupationEndTime() : Number
      {
         return this._occupationEndTime;
      }
      
      public function set occupationEndTime(param1:Number) : void
      {
         this._occupationEndTime = param1;
      }
      
      public function get protectionEndTime() : Number
      {
         return this._protectionEndTime;
      }
      
      public function set protectionEndTime(param1:Number) : void
      {
         this._protectionEndTime = param1;
      }
      
      public function get occupantName() : String
      {
         return this._occupantName;
      }
      
      public function set occupantName(param1:String) : void
      {
         this._occupantName = param1;
      }
      
      public function get occupantID() : int
      {
         return this._occupantID;
      }
      
      public function set occupantID(param1:int) : void
      {
         this._occupantID = param1;
      }
      
      public function get occupantGuildID() : int
      {
         return this._occupantGuildID;
      }
      
      public function set occupantGuildID(param1:int) : void
      {
         this._occupantGuildID = param1;
      }
      
      public function get inPageNum() : int
      {
         return this._inPageNum;
      }
      
      public function set inPageNum(param1:int) : void
      {
         this._inPageNum = param1;
      }
      
      public function get isNPC() : Boolean
      {
         return this._isNPC;
      }
      
      public function set isNPC(param1:Boolean) : void
      {
         this._isNPC = param1;
      }
   }
}

