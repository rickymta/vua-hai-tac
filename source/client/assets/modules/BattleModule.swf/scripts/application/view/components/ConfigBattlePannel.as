package application.view.components
{
   import battleConfig.BattleConfiger;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.comboBox.ComboBox;
   import mmo.ui.control.window.PopUpWindow;
   import sourceManager.SourceManager;
   
   public class ConfigBattlePannel extends PopUpWindow
   {
      
      private var obj:Array = new Array();
      
      private var _propertyList:Vector.<PropertyADT> = new Vector.<PropertyADT>();
      
      private var button:Button;
      
      private var deleteChar:Button;
      
      private var _inputList:Vector.<PropertySetter> = new Vector.<PropertySetter>();
      
      private var _mulityList:Vector.<PropertyListSetter> = new Vector.<PropertyListSetter>();
      
      private var id:PropertySetter;
      
      private var _cancle:Boolean = false;
      
      private var _idStart:uint = 1;
      
      private var _box:UIBox;
      
      private var _modelType:uint = 11;
      
      private var _list:ComboBox;
      
      private var choose:Button;
      
      private var roleModel:PropertyADT;
      
      public var heroTypeIndex:String = "A007";
      
      private var win:ChooseRolePanel = new ChooseRolePanel();
      
      private var _isDelete:Boolean = false;
      
      public function ConfigBattlePannel(param1:int = 550, param2:int = 650)
      {
         super(param1,param2);
         this.button = new Button("确定",null,100);
         this.addChild(this.button);
         this.button.addEventListener(MouseEvent.CLICK,this.onClick);
         this.button.x = 100;
         this.button.y = this.height - 35;
         this.deleteChar = new Button("删除当前角色",null,100);
         this.addChild(this.deleteChar);
         this.deleteChar.addEventListener(MouseEvent.CLICK,this.onDelete);
         this.deleteChar.x = 300;
         this.deleteChar.y = this.height - 35;
         this._box = new UIBox();
         this.addChild(this._box);
         this._box.x = 60;
         this._box.y = 37;
         this._box.styleToRow(26);
         this._box.lineSpace = 0;
         this.choose = new Button("选择角色",null,60);
         this.addChild(this.choose);
         this.choose.addEventListener(MouseEvent.CLICK,this.onChooseRole);
         this.choose.x = 460;
         this.choose.y = 90;
         BattleConfiger.getInstance().defaultModelType = this._modelType;
         SourceManager.instance.getRoleStringId(this._modelType);
      }
      
      protected function onChooseRole(param1:MouseEvent) : void
      {
         !this.win && (this.win = new ChooseRolePanel());
         this.win.closeHander = this.onRoleTypeChange;
         PopUpCenter.addPopUp(ChooseRolePanel.NAME,this.win,true,true);
      }
      
      protected function onRoleTypeChange(param1:Event = null) : void
      {
         this.heroTypeIndex = this.win.current;
      }
      
      public function getDefaultData() : void
      {
         var _loc2_:PropertyADT = null;
         this.obj.push({
            "nickName":"用户id",
            "name":"hid",
            "defaultValue":[this._idStart],
            "showType":"input"
         });
         this.obj.push({
            "nickName":"模型id",
            "name":"htid",
            "defaultValue":[this.heroTypeIndex],
            "showType":"input"
         });
         this.obj.push({
            "nickName":"最大hp",
            "name":"maxHp",
            "defaultValue":[10000],
            "showType":"input"
         });
         this.obj.push({
            "nickName":"力量",
            "name":"strength",
            "defaultValue":[1],
            "showType":"input"
         });
         this.obj.push({
            "nickName":"智力",
            "name":"intelligence",
            "defaultValue":[1],
            "showType":"input"
         });
         this.obj.push({
            "nickName":"敏捷",
            "name":"agile",
            "defaultValue":[1],
            "showType":"input"
         });
         this.obj.push({
            "nickName":"当前怒气",
            "name":"currRage",
            "defaultValue":[0],
            "showType":"input"
         });
         this.obj.push({
            "nickName":"最大怒气",
            "name":"maxRage",
            "defaultValue":[999],
            "showType":"input"
         });
         this.obj.push({
            "nickName":"格挡",
            "name":"parry",
            "defaultValue":[1000],
            "showType":"input"
         });
         this.obj.push({
            "nickName":"致命",
            "name":"fatal",
            "defaultValue":[1],
            "showType":"input"
         });
         this.obj.push({
            "nickName":"绝对防御",
            "name":"absoluteDefend",
            "defaultValue":[1],
            "showType":"input"
         });
         this.obj.push({
            "nickName":"绝对攻击",
            "name":"absoluteAttack",
            "defaultValue":[1],
            "showType":"input"
         });
         this.obj.push({
            "nickName":"基础物理攻击力",
            "name":"physicalAttackBase",
            "defaultValue":[200],
            "showType":"input"
         });
         this.obj.push({
            "nickName":"攻击加成",
            "name":"physicalAttackAddition",
            "defaultValue":[1],
            "showType":"input"
         });
         this.obj.push({
            "nickName":"物理伤害倍率",
            "name":"physicalAttackRatio",
            "defaultValue":[10000],
            "showType":"input"
         });
         this.obj.push({
            "nickName":"基础物理防御",
            "name":"physicalDefendBase",
            "defaultValue":[100],
            "showType":"input"
         });
         this.obj.push({
            "nickName":"物理防御加成",
            "name":"physicalDefendAddition",
            "defaultValue":[1],
            "showType":"input"
         });
         this.obj.push({
            "nickName":"基础魔法攻击",
            "name":"magicAttackBase",
            "defaultValue":[200],
            "showType":"input"
         });
         this.obj.push({
            "nickName":"魔法攻击加成",
            "name":"magicAttackAddition",
            "defaultValue":[1],
            "showType":"input"
         });
         this.obj.push({
            "nickName":"魔法攻击倍率",
            "name":"magicAttackRatio",
            "defaultValue":[10000],
            "showType":"input"
         });
         this.obj.push({
            "nickName":"基础魔法防御",
            "name":"magicDefendBase",
            "defaultValue":[100],
            "showType":"input"
         });
         this.obj.push({
            "nickName":"魔法防御加成",
            "name":"magicDefendAddition",
            "defaultValue":[1],
            "showType":"input"
         });
         this.obj.push({
            "nickName":"物理免伤倍率",
            "name":"physicalDamageIgnoreRatio",
            "defaultValue":[0],
            "showType":"input"
         });
         this.obj.push({
            "nickName":"必杀免伤倍率",
            "name":"killDamageIgnoreRatio",
            "defaultValue":[0],
            "showType":"input"
         });
         this.obj.push({
            "nickName":"魔法免伤倍率",
            "name":"magicDamageIgnoreRatio",
            "defaultValue":[0],
            "showType":"input"
         });
         this.obj.push({
            "nickName":"必杀攻击基础",
            "name":"killAttackBase",
            "defaultValue":[200],
            "showType":"input"
         });
         this.obj.push({
            "nickName":"必杀攻击加成",
            "name":"killAttackAddition",
            "defaultValue":[1],
            "showType":"input"
         });
         this.obj.push({
            "nickName":"必杀伤害倍率",
            "name":"killAttackRatio",
            "defaultValue":[10000],
            "showType":"input"
         });
         this.obj.push({
            "nickName":"基础必杀防御",
            "name":"killDefendBase",
            "defaultValue":[100],
            "showType":"input"
         });
         this.obj.push({
            "nickName":"必杀防御加成",
            "name":"killDefendAddition",
            "defaultValue":[1],
            "showType":"input"
         });
         this.obj.push({
            "nickName":"水属性攻击加成",
            "name":"waterAttackAddition",
            "defaultValue":[1],
            "showType":"input"
         });
         this.obj.push({
            "nickName":"火属性攻击加成",
            "name":"fireAttackAddition",
            "defaultValue":[1],
            "showType":"input"
         });
         this.obj.push({
            "nickName":"雷属性攻击加成",
            "name":"thunderAttackAddition",
            "defaultValue":[1],
            "showType":"input"
         });
         this.obj.push({
            "nickName":"风属性攻击加成",
            "name":"windAttackAddition",
            "defaultValue":[1],
            "showType":"input"
         });
         this.obj.push({
            "nickName":"水抗性",
            "name":"waterDefendBase",
            "defaultValue":[1],
            "showType":"input"
         });
         this.obj.push({
            "nickName":"火抗性",
            "name":"fireDefendBase",
            "defaultValue":[1],
            "showType":"input"
         });
         this.obj.push({
            "nickName":"雷抗性",
            "name":"thunderDefendBase",
            "defaultValue":[1],
            "showType":"input"
         });
         this.obj.push({
            "nickName":"风抗性",
            "name":"windDefendBase",
            "defaultValue":[1],
            "showType":"input"
         });
         this.obj.push({
            "nickName":"水属性攻击加成",
            "name":"waterAttackBase",
            "defaultValue":[1],
            "showType":"input"
         });
         this.obj.push({
            "nickName":"火属性攻击加成",
            "name":"fireAttackBase",
            "defaultValue":[1],
            "showType":"input"
         });
         this.obj.push({
            "nickName":"雷属性攻击加成",
            "name":"thunderAttackBase",
            "defaultValue":[1],
            "showType":"input"
         });
         this.obj.push({
            "nickName":"风属性攻击加成",
            "name":"windAttackBase",
            "defaultValue":[1],
            "showType":"input"
         });
         this.obj.push({
            "nickName":"装备攻击技能",
            "name":"attackSkill",
            "defaultValue":[1],
            "showType":"input"
         });
         this.obj.push({
            "nickName":"装备技能",
            "name":"arrSkill",
            "defaultValue":[-1],
            "showType":"input"
         });
         this.obj.push({
            "nickName":"反击技能",
            "name":"parrySkill",
            "defaultValue":[2],
            "showType":"input"
         });
         this.obj.push({
            "nickName":"怒气类技能",
            "name":"rageSkill",
            "defaultValue":[210],
            "showType":"input"
         });
         this.obj.push({
            "nickName":"魅惑技能",
            "name":"charmSkill",
            "defaultValue":[8],
            "showType":"input"
         });
         this.obj.push({
            "nickName":"混乱技能",
            "name":"chaosSkill",
            "defaultValue":[6],
            "showType":"input"
         });
         this.obj.push({
            "nickName":"命中",
            "name":"hit",
            "defaultValue":[10000],
            "showType":"input"
         });
         this.obj.push({
            "nickName":"闪躲",
            "name":"dodge",
            "defaultValue":[500],
            "showType":"input"
         });
         this.obj.push({
            "nickName":"基础怒气",
            "name":"rageBase",
            "defaultValue":[0],
            "showType":"input"
         });
         this.obj.push({
            "nickName":"怒气系数",
            "name":"rageRatio",
            "defaultValue":[0],
            "showType":"input"
         });
         this.obj.push({
            "nickName":"怒气修正值",
            "name":"rageAmend",
            "defaultValue":[0],
            "showType":"input"
         });
         this.obj.push({
            "nickName":"免疫",
            "name":"arrImmunedEffect",
            "defaultValue":[-1],
            "showType":"input",
            "datatype":"array"
         });
         var _loc1_:uint = 0;
         while(_loc1_ < this.obj.length)
         {
            _loc2_ = new PropertyADT(this.obj[_loc1_]);
            this.propertyList.push(_loc2_);
            _loc1_++;
         }
      }
      
      public function ini() : void
      {
         var _loc3_:PropertyADT = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:PropertySetter = null;
         if(!this.propertyList || this.propertyList.length <= 0)
         {
            this.getDefaultData();
         }
         var _loc1_:uint = this.propertyList.length;
         var _loc2_:uint = 0;
         while(_loc2_ < _loc1_)
         {
            _loc3_ = this.propertyList[_loc2_];
            _loc4_ = 30;
            _loc5_ = int(_loc2_);
            if(_loc3_.propertyName == "htid")
            {
               this.roleModel = _loc3_;
            }
            if(_loc2_ > 16)
            {
               _loc4_ = 240;
               _loc5_ -= 17;
            }
            if(_loc3_.showType == PropertyADT.SHOW_BY_INPUT)
            {
               _loc6_ = new PropertySetter(_loc3_.propertyTextName,_loc3_.propertyName,_loc3_.defaultValue,_loc3_);
               this._box.addChild(_loc6_);
               this._inputList.push(_loc6_);
               if(_loc3_.propertyName == "hid")
               {
                  this.id = _loc6_;
               }
            }
            _loc2_++;
         }
      }
      
      override protected function onExitBtnClick(param1:Event) : void
      {
         this._cancle = true;
         super.close();
      }
      
      public function start() : void
      {
         this.ini();
      }
      
      private function saveADT() : void
      {
         var _loc1_:uint = 0;
         var _loc2_:uint = 0;
         if(this._inputList)
         {
            _loc1_ = this._inputList.length;
            _loc2_ = 0;
            while(_loc2_ < _loc1_)
            {
               this._inputList[_loc2_].saveADT();
               _loc2_++;
            }
            if(this.roleModel)
            {
               this.roleModel.defaultValue = this.heroTypeIndex;
            }
         }
      }
      
      protected function onDelete(param1:MouseEvent) : void
      {
         this._isDelete = true;
         this.close();
      }
      
      override public function close() : void
      {
         this.saveADT();
         super.close();
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
         this.close();
      }
      
      override public function dispose() : void
      {
         super.dispose();
         this.closeHander = null;
         this._inputList = null;
         this._mulityList = null;
      }
      
      public function get isDelete() : Boolean
      {
         return this._isDelete;
      }
      
      public function get uid() : uint
      {
         return uint(this.id.value);
      }
      
      public function get propertyList() : Vector.<PropertyADT>
      {
         return this._propertyList;
      }
      
      public function set propertyList(param1:Vector.<PropertyADT>) : void
      {
         this._propertyList = param1;
      }
      
      public function get cancle() : Boolean
      {
         return this._cancle;
      }
      
      public function set idStart(param1:uint) : void
      {
         this._idStart = param1;
      }
   }
}

