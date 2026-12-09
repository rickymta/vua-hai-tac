package copy.ui.copyGroup
{
   import fl.motion.Color;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.Icon;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class GroupUI extends UISprite
   {
      
      private var _canEnter:Boolean;
      
      private var _bg:UISkin;
      
      private var _listOverBg:UISkin;
      
      private var _listSelBg:UISkin;
      
      public var groupIcon:Icon;
      
      private var _descBg:UISkin;
      
      public var groupName:Label;
      
      public var groupLevel:Label;
      
      public var groupDesc:String;
      
      public var challengeCondition:String;
      
      public var eliteCopyID:int;
      
      public function GroupUI()
      {
         super();
         this.buttonMode = true;
         this.mouseChildren = false;
         this._bg = UIManager.getUISkin("descBorder");
         this._bg.width = 144;
         this._bg.height = 109;
         this.addChild(this._bg);
         this._listOverBg = UIManager.getUISkin("focus_general");
         this._listOverBg.width = 144;
         this._listOverBg.height = 109;
         this._listOverBg.visible = false;
         this.addChild(this._listOverBg);
         this._listSelBg = UIManager.getUISkin("selected_general");
         this._listSelBg.setSize(152,117);
         this._listSelBg.x = -4;
         this._listSelBg.y = -4;
         this.groupIcon = new Icon();
         this.groupIcon.x = 2;
         this.groupIcon.y = 2;
         this.addChild(this.groupIcon);
         this._descBg = UIManager.getUISkin("text_bg_3");
         this._descBg.width = 144;
         this._descBg.height = 32;
         this._descBg.x = 2;
         this._descBg.y = 76;
         this.addChild(this._descBg);
         this.groupName = new Label("",TextFormatLib.format_0xebce82_12px);
         this.groupName.x = this._descBg.x;
         --this._descBg.y;
         this.groupName.selectable = false;
         this.addChild(this.groupName);
         this.groupLevel = new Label("",TextFormatLib.format_0xebce82_12px);
         this.groupLevel.x = this._descBg.x;
         this.groupLevel.y = this.groupName.y + 14;
         this.groupLevel.selectable = false;
         this.addChild(this.groupLevel);
      }
      
      public function get canEnter() : Boolean
      {
         return this._canEnter;
      }
      
      public function set canEnter(param1:Boolean) : void
      {
         this._canEnter = param1;
         var _loc2_:Color = new Color();
         if(this._canEnter)
         {
            _loc2_.brightness = 0;
            transform.colorTransform = _loc2_;
         }
         else
         {
            _loc2_.brightness = -0.5;
            transform.colorTransform = _loc2_;
         }
      }
      
      public function setGroupData(param1:int, param2:String, param3:String, param4:String, param5:String, param6:String) : void
      {
         this.eliteCopyID = param1;
         if(param2 != "" && param2 != null)
         {
            this.groupIcon.setData(param2);
         }
         this.groupName.text = param3 ? param3 : "";
         this.groupLevel.text = StringUtil.substitute(Globalization.getString("copy.22"),param4);
         this.groupDesc = param5 ? param5 : "";
         this.challengeCondition = param6 ? param6 : "";
      }
      
      public function listOverHandler(param1:Boolean) : void
      {
         this._listOverBg.visible = param1;
      }
      
      public function setSelectStatus(param1:Boolean) : void
      {
         if(param1)
         {
            this.addChild(this._listSelBg);
         }
         else
         {
            this._listSelBg.parent && this._listSelBg.parent.removeChild(this._listSelBg);
         }
      }
   }
}

