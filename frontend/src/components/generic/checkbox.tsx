interface CheckboxProps {
    checked: boolean;
    disabled?: boolean;
    onChange?: (checked: boolean) => void;
}

const Checkbox: React.FC<CheckboxProps> = ({
    checked,
    disabled = false,
    onChange,
}) => {
    return (
        <button
            type="button"
            role="checkbox"
            aria-checked={checked}
            disabled={disabled}
            onClick={() => !disabled && onChange?.(!checked)}
            className={`
                flex h-6 w-9 items-center justify-center
                rounded-md border transition-all duration-200
                focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-blue-500 focus-visible:ring-offset-2
                ${ checked ? "bg-blue-600 border-blue-600" : "bg-white dark:bg-zinc-900 border-zinc-300 dark:border-zinc-700"}
                ${disabled ? "opacity-50 cursor-not-allowed" : "cursor-pointer hover:border-blue-400"}
            `}
        >
            <svg
                viewBox="0 0 20 20"
                fill="none"
                className={`h-4 w-4 text-white transition-all duration-200 ${checked ? "opacity-100 scale-100" : "opacity-0 scale-75"}`}
            >
                <path
                    d="M16.3 5.7a1 1 0 0 1 0 1.4l-7.5 7.5a1 1 0 0 1-1.4 0L3.7 11.9a1 1 0 1 1 1.4-1.4l2.3 2.3 6.8-6.8a1 1 0 0 1 1.4 0z"
                    fill="currentColor"
                />
            </svg>
        </button>
    );
};

export default Checkbox